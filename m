From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Init deno language support
Date: Fri, 26 Jul 2024 19:41:13 +0000
Message-ID: <326003.c2253359442@nixpkgs.nixlore.dev>
In-Reply-To: <326003@nixpkgs.nixlore.dev>
References: <326003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326003#issuecomment-2253359442
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Here you go](https://github.com/emilazy/nix-deno-draft). I haven’t really done anything to update it but you can get the basic gist, at least. I think if you messed with the `headers` thing you could reproduce the issues I had with importing JavaScript vs. JSON files, but it’s possible Deno’s behaviour has changed since. If you can’t manage to make it break, I can try to write up a reproducer. It’s unclear what the ecosystem impact would be of just punting on that problem, anyway, but I think there are other headers that seemed relevant. I meant to spend more time pushing Deno upstream to define the list of headers they care about and include them in their lock file hashes, but I never got around to it.

Note that while I think the developer experience of a non‐IFD, non‐FOD based solution like this is second to none, and it’d be a great synergy between the Deno and Nix ecosystems if it could be made to work elegantly, there is [some backlash to vendoring lock files in Nixpkgs](https://github.com/NixOS/nixpkgs/issues/327064) currently, so it may be that a FOD‐based approach like yours is more palatable for Nixpkgs use. Ideally, both would be supported, and share as much interface as possible.

I hope the code is useful or at least interesting to you. Please let me know if you have any questions or want me to test something out.
