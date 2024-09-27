From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsop: init at 0.3.9
Date: Fri, 27 Sep 2024 21:12:27 +0000
Message-ID: <344650.rc1779165254@nixpkgs.nixlore.dev>
In-Reply-To: <344650.patch.59ab5b9c5316@nixpkgs.nixlore.dev>
References: <344650@nixpkgs.nixlore.dev> <344650.patch.59ab5b9c5316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344650#discussion_r1779165254
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsop/package.nix b/pkgs/by-name/rs/rsop/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  cargoHash = "sha256-DJVgnfPpXf8hGX6Dv6W8GzqspMEFZHc2/Fkn1MZRXd0=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ pcsclite ];
> +
> +  passthru = {

A basic test might be nice
```suggestion
  passthru = {
    tests.version = testers.testVersion {
      command = "rsop version";
      package = rsop;
    };
```
