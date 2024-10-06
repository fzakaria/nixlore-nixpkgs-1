From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discuss how many versions of Kernel flavors to keep
Date: Sun, 06 Oct 2024 19:00:12 +0000
Message-ID: <346018.c2395545055@nixpkgs.nixlore.dev>
In-Reply-To: <346018@nixpkgs.nixlore.dev>
References: <346018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346018#issuecomment-2395545055
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure if we have a programmatic way of telling which kernel is the latest LTS. It would be easy to adapt the script to only maintain the latest LTS kernel that has patches and the latest stable kernel that has patches if we have a reliable source of that data it can read from.

To clarify: Although the `linux-hardened` upstream is pretty good at releasing patches quickly, they’re not perfect at it. So if we only carried the latest stable and latest LTS we might end up with hardened kernels disappearing. What would make the most sense is “latest stable with hardened patches available” and “latest LTS with hardened patches available”. For instance, if `mainline.json` contained a flag representing which versions are LTS, it would be easy to do this.
