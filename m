From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Sat, 03 Aug 2024 16:29:40 +0000
Message-ID: <331491.c2266957915@nixpkgs.nixlore.dev>
In-Reply-To: <331491@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#issuecomment-2266957915
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I added multiple outputs, thought i believe we should include everything by default, doc and examples, I added the outputsToInstall to be the outputs by default to not degrade user exprerience, correct me if im wrong. Everything works on my machine. d-brasher could you enlighten me why when we install it we put docs in $out and not in doc but examples in $examples. I added keyword for more clarity in the desktop item.

I don't have a strong opinion on which outputs it's better to install by default, so feel free to do as you please!

As written [here](https://nixos.org/manual/nixpkgs/stable/#multiple-output-file-type-groups) there are some paths under `$out` that are automatically recognized and moved to a separate output if specified. One of these is `share/doc/`, which goes on the `doc` output if specified.

However, `$examples` is a custom output, so we need to manually assign files to it.

(Or so that is what I understand by reading the documentation :sweat_smile:)
