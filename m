From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] lib: add option parameter for default value priority
Date: Sun, 03 Nov 2024 21:33:17 +0000
Message-ID: <296979.c2453584348@nixpkgs.nixlore.dev>
In-Reply-To: <296979@nixpkgs.nixlore.dev>
References: <296979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296979#issuecomment-2453584348
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see where you're coming from but I think I still prefer `default` over `preset` actually; I think it's still a fitting name. It's still the default value if you don't touch it. This only changes what happens to that default value when you set the option and there it still remains the default value, just that it "adds" itself to whatever value is set.

I think it's perfectly expectable for configuration system's default values to remain in effect when an option is set, so I don't think this violates the principle of least surprise. I'd even argue it's more of a quirk of the NixOS module system that this wasn't possible before. We're used to only overrides of course but I don't think an outsider would consider it odd if both overriding and merging a default value was possible.

I don't see a dependency between PR and potentially renaming `default` though; it's entirely independent. We can just change the naming for defaultPriority later together with all the other default\* parameter names if/when we decide to do it. If such a change was already cut and dried, I'd wait of course but this appears to be the first time you bring it up and it's very much still up to debate whether it actually needs to happen.

I'd prefer to keep the name for `default` out of scope for this PR.
