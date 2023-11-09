From: "dotemup" <dotemup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wsjtx: unvendor hamlib
Date: Thu, 09 Nov 2023 23:54:50 +0000
Message-ID: <266355.c1804859125@nixpkgs.nixlore.dev>
In-Reply-To: <266355@nixpkgs.nixlore.dev>
References: <266355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266355#issuecomment-1804859125
X-GitHub-Login: dotemup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mattmelling Tested today, failed on split mode with FLRig
``` 
Hamlib error: Content-length: 168

<?xml version="1.0"?>
<methodResponse><params><param>
	<value><array><data><value></value><value></value></data></array></value>
</param></params></methodResponse>

xml_parse2: value returned=''
xml_parse2: xml='<methodResponse><params><param>
	<value><array><data><value></value><value></value></data></array></value>
</param></params></methodResponse>
'
flrig_transaction: no value returned
    4:flrig.c(600):flrig_transaction returning(8) 
   3:flrig.c(1701):flrig_get_mode returning(8) 
  2:flrig.c(2018):flrig_set_split_freq_mode returning(8) 
 1:rig_set_split_freq_mode: elapsed=818ms
 1:rig.c(4843):rig_set_split_freq_mode returning(8) 
Protocol error
Protocol error
 while setting split TX frequency and mode

Timestamp: 2023-11-09T23:53:01.866Z ```
