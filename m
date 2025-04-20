From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sdl3-image: add option to disable stb and modernize
Date: Sun, 20 Apr 2025 15:45:13 +0000
Message-ID: <400078.c2817228660@nixpkgs.nixlore.dev>
In-Reply-To: <400078@nixpkgs.nixlore.dev>
References: <400078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400078#issuecomment-2817228660
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll need to use a version regex to avoid picking up 2.x releases:
```nix
passthru.updateScript = nix-update-script {
  extraArgs = [
    "--version-regex"
    "release-(3\\..*)"
  ];
};
```
