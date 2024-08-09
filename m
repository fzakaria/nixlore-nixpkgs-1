From: "AtaraxiaSjel" <AtaraxiaSjel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocserv: "error in crypt()" in ocpasswd
Date: Fri, 09 Aug 2024 14:47:56 +0000
Message-ID: <333428.c2278124110@nixpkgs.nixlore.dev>
In-Reply-To: <333428@nixpkgs.nixlore.dev>
References: <333428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333428#issuecomment-2278124110
X-GitHub-Login: AtaraxiaSjel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now I am using bcrypt hashing with htpasswd:
```console
> htpasswd -B -c sample.passwd example
New password: 
Re-type new password: 
Adding password for user example
```
and then add user group in .passwd file:
```patch
-example:$2y$05$6.wxVQbEkD4C7XzJUc/I8.RVd4PZBOUI8olIFuaGBWG7pa78ylXa6
+example:*:$2y$05$6.wxVQbEkD4C7XzJUc/I8.RVd4PZBOUI8olIFuaGBWG7pa78ylXa6
```

Interestingly, if I am using SHA-256 hashing with htpasswd I got:
```console
> htpasswd -2 -c sample.passwd example
New password: 
Re-type new password: 
htpasswd: crypt() failed: Invalid argument
```

Maybe something isn't right with my system configuration, but I don't know how to trace the problem.
