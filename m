From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.planetary-computer: init at 1.0.0
Date: Thu, 27 Feb 2025 16:29:31 +0000
Message-ID: <383347.r2648382270@nixpkgs.nixlore.dev>
In-Reply-To: <383347@nixpkgs.nixlore.dev>
References: <383347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383347#pullrequestreview-2648382270
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- If this is only a package/application, move it to `pkgs/by-name/pl/planetary-computer/package.nix` and use `buildPythonApplication`
- If it is also a python library, that you can `import`, then leave it there, but create a `pkgs/by-name/pl/planetary-computer/package.nix` file with:
  ```nix
  { python3Packages }: with python3Packages; toPythonApplication planetary-computer
  ```
