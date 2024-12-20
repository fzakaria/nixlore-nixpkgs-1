From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: code-cursor for linux-arm64
Date: Fri, 20 Dec 2024 19:12:53 +0000
Message-ID: <366777.c2557579025@nixpkgs.nixlore.dev>
In-Reply-To: <366777@nixpkgs.nixlore.dev>
References: <366777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366777#issuecomment-2557579025
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, I don't think we'll be able to support this on NixOS much longer. Their download system is incompatible with Nix's in that it 1) doesn't keep older builds around long enough, 2) doesn't let you get a build by release (version), and 3) has no way to detect new release numbers.

We're relying on a hack -- pulling the builds off todesktop.com which they seem to be using to create app images. We got lucky in that their download script used to redirect there (so we could grab the api key and bake it into our derivation), but now they redirect multiple times to get to their own server.

Here's what downloading from their linux-arm64 link looks like:

```sh
❯ curl -s -L -D - https://api2.cursor.sh/updates/download-latest\?os\=cli-linux-arm64 -o /dev/null -w '%{url_effective}'
HTTP/2 302 
date: Fri, 20 Dec 2024 19:00:45 GMT
content-length: 0
location: ./download/1d610252e6812bf33245763f0742a534fd0f1d90/cli-linux-arm64.tar.gz
vary: Origin
access-control-allow-credentials: true
access-control-expose-headers: Grpc-Status, Grpc-Message, Grpc-Status-Details-Bin, Content-Encoding, Connect-Content-Encoding, traceparent, x-amzn-trace-id, x-request-id

HTTP/2 302 
date: Fri, 20 Dec 2024 19:00:45 GMT
content-length: 0
location: https://cursor.blob.core.windows.net/remote-releases/1d610252e6812bf33245763f0742a534fd0f1d90/cli-linux-arm64.tar.gz
vary: Origin
access-control-allow-credentials: true
access-control-expose-headers: Grpc-Status, Grpc-Message, Grpc-Status-Details-Bin, Content-Encoding, Connect-Content-Encoding, traceparent, x-amzn-trace-id, x-request-id

HTTP/1.1 200 OK
Content-Length: 8158984
Content-Type: application/x-tar
Content-MD5: /f8AgNVoAvAF2aRFpyo4ig==
Last-Modified: Thu, 19 Dec 2024 23:42:43 GMT
ETag: 0x8DD2086D58DB2C0
Server: Windows-Azure-Blob/1.0 Microsoft-HTTPAPI/2.0
x-ms-request-id: 03c2330e-401e-004f-7111-5312f0000000
x-ms-version: 2009-09-19
x-ms-lease-status: unlocked
x-ms-blob-type: BlockBlob
Access-Control-Expose-Headers: x-ms-request-id,Server,x-ms-version,Content-Type,Last-Modified,ETag,Content-MD5,x-ms-lease-status,x-ms-blob-type,Content-Length,Date,Transfer-Encoding
Access-Control-Allow-Origin: *
Date: Fri, 20 Dec 2024 19:00:45 GMT

https://cursor.blob.core.windows.net/remote-releases/1d610252e6812bf33245763f0742a534fd0f1d90/cli-linux-arm64.tar.gz%                  
```

## What you can do

EDIT: Hold on, I have an idea that may solve this. Let's not bother the forum yet.

(TL;dr if they publish correct AppImage files,I can write a script to download the AppImage and read an embedded version number. That would let us do automated updates.)

You can try going to the forum to persuade them to meet our requirements (download by version number, including older builds back at least 2-4 weeks to allow time for people to migrate; and provide a way to get a link to the newest build that includes a version number so we can trigger automatic updates.)

All of this could be handled through their download script if they accepted parameters for version number and os, and if their "latest" version returned a download link that included the version in the path or filename. 

Without this, we could lose downloads permanently if they bring their builds in-house (instead of using todesktop.com).
