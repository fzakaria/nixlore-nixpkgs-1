From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mptcpd: init at 0.13
Date: Thu, 14 Nov 2024 16:00:01 +0000
Message-ID: <355928.rc1842477972@nixpkgs.nixlore.dev>
In-Reply-To: <355928.patch.d3aff108c8c3@nixpkgs.nixlore.dev>
References: <355928@nixpkgs.nixlore.dev> <355928.patch.d3aff108c8c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355928#discussion_r1842477972
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mptcpd/package.nix b/pkgs/by-name/mp/mptcpd/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  # ref. https://github.com/multipath-tcp/mptcpd/blob/main/README.md#bootstrapping
> +  preConfigure = "./bootstrap";
> +
> +  # fix: 'To avoid this warning please remove this line from your configuration file or upgrade it using "doxygen -u"'
> +  postConfigure = "doxygen -u";
> +
> +  configureFlags = [
> +    "--with-systemdsystemunitdir=${placeholder "out"}/etc/systemd/system"

```suggestion
    "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
```
