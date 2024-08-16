From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer, bambu-studio, prusa-slicer: fix segfault on start
Date: Fri, 16 Aug 2024 13:07:33 +0000
Message-ID: <331624.c2293479016@nixpkgs.nixlore.dev>
In-Reply-To: <331624@nixpkgs.nixlore.dev>
References: <331624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331624#issuecomment-2293479016
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently setting this variable in the first place is not a good idea as @SuperSandro2000 points out here https://github.com/NixOS/nixpkgs/issues/328235#issuecomment-2293105828. Unsetting it for applications that have issues when it (like these three) seems to be a double edged sword; we might prevent a segfault but on the other hand it may be due to a bad system configuration in the first place.

Therefore, I'm not sure whether unsetting it is the right way to go about this. But tracing random segfaults back to that variable is quite hard, especially since this configuration is recommended [by Hyrpland](https://wiki.hyprland.org/Nvidia/#environment-variables) and so I suspect there are many people using it without making the connection that it causes this kind of problem.

Not sure what the best course of action is here, I'd appreciate any input.
