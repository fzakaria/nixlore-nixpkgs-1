From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fprintd-1.94.2
Date: Sat, 23 Mar 2024 13:30:16 +0000
Message-ID: <298150.c2016495820@nixpkgs.nixlore.dev>
In-Reply-To: <298150@nixpkgs.nixlore.dev>
References: <298150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298150#issuecomment-2016495820
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Addressed the pam rule issue with #298211
>
> Having the same error building from this pull request.

How did you apply it? After applying it to my local-checkout of nixpkgs which I use to build my system from and updating flake inputs I was able to import `nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-23.11";` (inputs-definition) as second package-set and set `service.fprintd.package = <nixpkgs-stable import>.fprintd;` and was able to rebuild without applying above overlay.

So this does not solve the issue of timing-out tests but it solves the issue that using the stable-package (which is the same version) wasn't helping either.
