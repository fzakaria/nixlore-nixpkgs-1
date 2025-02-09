From: "Tobix99" <Tobix99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: 2024.12.0 -> 2025.1.2
Date: Sun, 09 Feb 2025 18:31:21 +0000
Message-ID: <378937.c2646471745@nixpkgs.nixlore.dev>
In-Reply-To: <378937@nixpkgs.nixlore.dev>
References: <378937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378937#issuecomment-2646471745
X-GitHub-Login: Tobix99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So my problem at the moment is, that the builder is not finding the esbuild package. It tries to download on the fly but fails as it's using the npm offline [flag](https://github.com/NixOS/nixpkgs/blob/6adcf70baf93366e978a44d343fceecac5dcb4a1/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh#L85).

I tried to put it as a input, but then it complained that the version is to new (0.24.1 and it expects 0.23.0).

Also I found, that 2025.1.0 is building fine, but 2025.1.1 is where the build problem starts.

`esbuild` is in the optional dependencies in the `package.json` file, but it's not downloading or finding it in the `node_modules` folder.
