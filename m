From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mbrola-voices: extract from mbrola, allow language selection
Date: Thu, 25 Jul 2024 06:25:50 +0000
Message-ID: <329650.c2249553178@nixpkgs.nixlore.dev>
In-Reply-To: <329650@nixpkgs.nixlore.dev>
References: <329650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329650#issuecomment-2249553178
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤔 the overlay approach won't be a good longer-term solution, as it really needs lots of rebuild work to get the ISOs (every time a rebuild happens).  Users would be slightly impacted on installation from that media, as hashes of those packages would differ, so they couldn't be pulled from the ISO.

Using the reduced set of voices by default... maybe, I'm no good with accessibility.  Decoupling the data and plugging it by some environment variable is probably the best shot for longer-term solutions, though it's "less pure".  Maybe this WIP PR: #329658
