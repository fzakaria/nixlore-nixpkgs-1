From: "rwxae" <rwxae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Exodus 24.19.4
Date: Sat, 26 Jul 2025 16:17:24 +0000
Message-ID: <351628.c3122109309@nixpkgs.nixlore.dev>
In-Reply-To: <351628@nixpkgs.nixlore.dev>
References: <351628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351628#issuecomment-3122109309
X-GitHub-Login: rwxae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the problem was in the incorrect pattern for `substituteInPlace`:
```diff
    substituteInPlace $out/share/applications/exodus.desktop \
-         --replace 'Exec=bash -c "cd \`dirname %k\` && ./Exodus %u"' "Exec=Exodus %u"
+         --replace 'Exec=bash -c "cd \\`dirname %k\\` && ./Exodus %u"' "Exec=Exodus %u"
```

More on this here https://github.com/NixOS/nixpkgs/issues/400985#issuecomment-3122103920
