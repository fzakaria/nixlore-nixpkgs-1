From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] temurin-bin: add version 25 (early access)
Date: Mon, 26 May 2025 22:16:07 +0000
Message-ID: <368598.c2910699350@nixpkgs.nixlore.dev>
In-Reply-To: <368598@nixpkgs.nixlore.dev>
References: <368598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368598#issuecomment-2910699350
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also added the following to both `jdk-linux-base.nix` and `jdk-darwin-base.nix`:

```
    installCheckPhase = ''
      $out/bin/java -version 2>&1 | grep -q "${sourcePerArch.${cpuName}.version}"
    '';
```

I noticed that the `jbang` package had a similar test, so added it here. I'm not sure what the best practices are for adding tests to Nixpkgs packages.
