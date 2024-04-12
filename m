From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livi: init at 0.0.6
Date: Fri, 12 Apr 2024 12:45:20 +0000
Message-ID: <295711.c2051693545@nixpkgs.nixlore.dev>
In-Reply-To: <295711@nixpkgs.nixlore.dev>
References: <295711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295711#issuecomment-2051693545
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reviewing this.

> should be in nativeBuildInputs

I think I'm confused about this. I read the nix documentation about nativeBuildInputs and buildInputs. If I understand it correctly nativeBuildInputs are build time dependencies that are arch dependent. They make it possible to cross compile for other systems too. buildInputs are the runtime dependencies. right?

I have an issue with this packages. It requires gstreamer on runtime. I assumed adding gst_all_1 packages to buildInputs  would fix that. 
But It seems like that's not the case. If I create a shell with livi, it can't find gst elements.
Do I need to do anything specific to include gst in the derivation?

> Not adding yourself to maintainers?

I thought it should be better if a user of the app becomes the maintainer. That being said, I'm ok with maintaining it myself too.
