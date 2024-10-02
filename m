From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] php83: 8.3.11 -> 8.3.12, php82: 8.2.23 -> 8.2.24, php81: 8.1.29 -> 8.1.30
Date: Wed, 02 Oct 2024 09:01:18 +0000
Message-ID: <344937.c2387972270@nixpkgs.nixlore.dev>
In-Reply-To: <344937@nixpkgs.nixlore.dev>
References: <344937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344937#issuecomment-2387972270
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be us this time fwiw:
```
========DIFF========
001- === Request with one cookie ===
002- POST / HTTP/1.1
003- Host: %s
004- Connection: Keep-Alive
005- User-Agent: PHP-SOAP/%s
006- Content-Type: text/xml; charset=utf-8
007- SOAPAction: "misc-uri#foo"
008- Content-Length: %d
009- Cookie: testcookie1=true
010- 
011- === Request with two cookies ===
012- POST / HTTP/1.1
013- Host: %s
014- Connection: Keep-Alive
015- User-Agent: PHP-SOAP/%s
016- Content-Type: text/xml; charset=utf-8
017- SOAPAction: "misc-uri#foo"
018- Content-Length: %d
019- Cookie: testcookie1=true; testcookie2=true
001+ Server failed to start
002+ Server output:
003+ [Wed Oct  2 08:58:23 2024] Failed to listen on localhost:0 (reason: php_network_getaddresses: getaddrinfo for localhost failed: nodename nor servname provided, or not known)
004+ <br />
005+ <b>Warning</b>:  Unknown: php_network_getaddresses: getaddrinfo for localhost failed: nodename nor servname provided, or not known in <b>Unknown</b> on line <b>0</b><br />
========DONE========

```
