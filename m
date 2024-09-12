From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `luarocks-packages-updater` script is flaky
Date: Thu, 12 Sep 2024 22:16:30 +0000
Message-ID: <339236.c2347338088@nixpkgs.nixlore.dev>
In-Reply-To: <339236@nixpkgs.nixlore.dev>
References: <339236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339236#issuecomment-2347338088
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

301 is for redirection:
```
➜ curl 'http://www.inf.puc-rio.br/~roberto/lpeg/lpeg-1.1.0.tar.gz'
<!DOCTYPE HTML PUBLIC "-//IETF//DTD HTML 2.0//EN">
<html><head>
<title>301 Moved Permanently</title>
</head><body>
<h1>Moved Permanently</h1>
<p>The document has moved <a href="https://www.inf.puc-rio.br/~roberto/lpeg/lpeg-1.1.0.tar.gz">here</a>.</p>
</body></html>
```
If I follow the redirection:
```
curl 'https://www.inf.puc-rio.br/~roberto/lpeg/lpeg-1.1.0.tar.gz'
curl: (35) OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
```
Note sure what that means. certificate issue ? firefox is fine with https://www.inf.puc-rio.br/~roberto/lpeg/ . No big warning about a self-signed certificate (website is let's encrypt).

Several options:
1. ideally someone asks them to fix it. I've done my fair deal of lua ecosystem fixup so I pass. They should at least
2. you can modify in the luarocks csv file to use an alternate valid rockspec (towards one of your fork for instance, I've done it in the past for faulty packages. Not great but well..)
3. remove lpeg from the update list and add it back. Or move it to lua/overrides.nix so it doesn't get autoupdated for now
