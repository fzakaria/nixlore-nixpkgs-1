From: "dotemup" <dotemup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wsjtx: unvendor hamlib
Date: Sat, 11 Nov 2023 16:50:33 +0000
Message-ID: <266355.c1806863366@nixpkgs.nixlore.dev>
In-Reply-To: <266355@nixpkgs.nixlore.dev>
References: <266355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266355#issuecomment-1806863366
X-GitHub-Login: dotemup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright so I did a very deep dive last night looking into the xml responses in trace and comparing to the source for hamlib 4.5.5 to see how the flrig transactions were being carried out. Something weird happening when it tries to start checking for features.

Also started hacking on the hamlib_4 package to build it from source instead the tarball to see if there was anything weird going on there before trying to build wsjtx. I thought there could be an issue with rigmem xml support when building hamlib.
https://github.com/Hamlib/Hamlib/blob/6351d5deacd5b2ba37c307fe6430965fa86573f4/configure.ac#L451-L465

Here's the wsjtx error returned again.
[wsjtx-error.txt](https://github.com/NixOS/nixpkgs/files/13325988/wsjtx-error.txt)

Here's a dump of the flrig trace.
[xml-trace.txt](https://github.com/NixOS/nixpkgs/files/13325989/xml-trace.txt)

When the transaction starts Hamlib queries rig to see if it has these rig features.
https://github.com/Hamlib/Hamlib/blob/6351d5deacd5b2ba37c307fe6430965fa86573f4/rigs/dummy/flrig.c#L875-L903

I'm not sure where those are defined as the 817/818 code it doesn't have those bwA bwB calls to check bandwidth on the vfo but only a few rigs do, the 7300 doesn't seem to have them directly either. So I'm not sure how those get worked out...
https://github.com/Hamlib/Hamlib/blob/master/rigs/yaesu/ft817.c#L442-L597

I think the issue in the xml trace is here:

rig.get_bwA call returns a valid response with NONE, so flrig thinks we have that feature, which isn't really true.
```
06:00:46.801 : readRequest:
 <?xml version="1.0"?>
<?clientid="hamlib(9444)"?>
<methodCall><methodName>rig.get_bwA</methodName>
</methodCall>
06:00:46.801 : writeResponse:
 HTTP/1.1 200 OK
Server: XMLRPC++ 0.8
Content-Type: text/xml
Content-length: 172
 
<?xml version="1.0"?>
<methodResponse><params><param>
	<value><array><data><value>NONE</value><value></value></data></array></value>
</param></params></methodResponse> 
```
Then tries to do the rig.set_bwA which faults so it should know we don't have that feature.
```
06:00:46.659 : readRequest:
 <?xml version="1.0"?>
<?clientid="hamlib(9444)"?>
<methodCall><methodName>rig.set_bwA</methodName>
</methodCall>
06:00:46.659 : writeResponse:
 HTTP/1.1 200 OK
Server: XMLRPC++ 0.8
Content-Type: text/xml
Content-length: 263
 
<?xml version="1.0"?>
<methodResponse><fault>
	<value><struct><member><name>faultCode</name><value><i4>-1</i4></value></member><member><name>faultString</name><value>rig.set_bwA: unknown method name</value></member></struct></value>
</fault></methodResponse>
```
But the flrig.c for bandwidth says, oh you have get_bwA you should have get_bwB. Which we don't have it.
https://github.com/Hamlib/Hamlib/blob/6351d5deacd5b2ba37c307fe6430965fa86573f4/rigs/dummy/flrig.c#L1685-L1704

Because of that when it calls get_bwB there's no data in the xml. It doesn't return NONE like the get_bwA does. So it tries it 4 times and then throws an error in wsjtx.
```
06:00:46.809 : readRequest:
 <?xml version="1.0"?>
<?clientid="hamlib(9444)"?>
<methodCall><methodName>rig.get_bwB</methodName>
</methodCall>
06:00:46.809 : writeResponse:
 HTTP/1.1 200 OK
Server: XMLRPC++ 0.8
Content-Type: text/xml
Content-length: 168
 
<?xml version="1.0"?>
<methodResponse><params><param>
	<value><array><data><value></value><value></value></data></array></value>
</param></params></methodResponse>
```
I switch from true split to fake it and things started working... But kind of frustrating and dumb because I do have split, just not any bandwidth control.
