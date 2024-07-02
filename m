From: "cesare-montresor" <cesare-montresor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: facetimehd
Date: Tue, 02 Jul 2024 19:46:41 +0000
Message-ID: <280306.c2204242752@nixpkgs.nixlore.dev>
In-Reply-To: <280306@nixpkgs.nixlore.dev>
References: <280306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280306#issuecomment-2204242752
X-GitHub-Login: cesare-montresor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Create the keys:

```
openssl req -new -nodes -utf8 -sha512 -days 36500 -batch -x509 -config x509.genkey -outform DER -out signing_key.x509 -keyout signing_key.pem
```


Copy them into this folder, the keys need to be created in
```
/lib/modules/$(uname -r)/build/certs/
```

sources:
https://superuser.com/questions/1214116/no-openssl-sign-file-signing-key-pem-leads-to-error-while-loading-kernel-modules
https://askubuntu.com/a/1178467/397404
