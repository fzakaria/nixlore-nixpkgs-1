From: "alienman5k" <alienman5k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bruno tabs show unnecessary scrollbar on Darwin systems making the UI to look bad
Date: Tue, 02 Jul 2024 23:06:07 +0000
Message-ID: <324176.c2204640560@nixpkgs.nixlore.dev>
In-Reply-To: <324176@nixpkgs.nixlore.dev>
References: <324176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324176#issuecomment-2204640560
X-GitHub-Login: alienman5k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been able to fix this locally by doing a substitute, but I think it would be better to add a patch instead and remove the content on this lines:
https://github.com/usebruno/bruno/blob/bd61e453eeba2155647bf7abe9757a43398d601f/packages/bruno-app/src/globalStyles.js#L166C3-L189C4j

Just for reference this is what I added just for a quick workaround on
```
 postPatch = ''
    substituteInPlace scripts/build-electron.sh \
      --replace-fail 'if [ "$1" == "snap" ]; then' 'exit 0; if [ "$1" == "snap" ]; then'
    ${if stdenv.isDarwin then ''
      substituteInPlace packages/bruno-app/src/globalStyles.js \
        --replace-fail 'scrollbar-width: thin;' 'scrollbar-width: none;'
        '' else ''
        ''
      }
  '';
```
