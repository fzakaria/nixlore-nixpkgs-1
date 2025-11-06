From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] voikko-fi: init at 2.5
Date: Thu, 06 Nov 2025 15:51:38 +0000
Message-ID: <420749.r3428942876@nixpkgs.nixlore.dev>
In-Reply-To: <420749@nixpkgs.nixlore.dev>
References: <420749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420749#pullrequestreview-3428942876
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

We chatted with @lajp and I think it's fine to merge this as is:

- I asked if there's going to be more `voikko-${lang}` packages to warrant a subscope: `voikko` is built specifically for Finnish, and the only other dictionary currently implemented is for Hungarian; IMO that means there's no need for over-generalization
- I asked how dictionaries are linked/discovered by the leaf packages (e.g. libreoffice, neovim, &c via enchant): one could link a dictionary into the binary at build time (adds about 4M for Finnish), but we'd still need to have at least two derivations (or phases) for bootstrap (libvoikko is used to built voikko-fi), and I'm not 100% sure all revdeps are as "fat" and user-facing as libreoffice; the late-binding supported by the package is environment variable and XDG-relative paths; I think we should advertise the environment variable via a NixOS module (I'd also mention it in libvoikko or voikko-fi description, otoh this is not an established practice)

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
