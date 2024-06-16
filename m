From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add a name option to all systemd units
Date: Sun, 16 Jun 2024 13:26:55 +0000
Message-ID: <297726.c2171651156@nixpkgs.nixlore.dev>
In-Reply-To: <297726@nixpkgs.nixlore.dev>
References: <297726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297726#issuecomment-2171651156
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, but we'd have to duplicate a lot of logic in nixpkgs if we didn't use any upstream units.

And besides the dependencies there are also all the sandboxing and hardening options which we often do want to get from upstream to reduce maintenance churn, e.g. some upstream units have syscall filters that need to be kept in sync with the code.

But even in the presence of upstream units, I think there's value to having eval time errors where possible, and when using no-op drop-ins for upstream units, you can get full coverage without having to duplicate all those units and having to keep them in sync with upstream.

Let me know if you encounter any issues, I'm happy to know that others are using this and we can definitely iterate on the implementation if we find potential improvements.
