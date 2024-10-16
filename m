From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: don't include /var
Date: Wed, 16 Oct 2024 11:11:06 +0000
Message-ID: <348973.r2372095913@nixpkgs.nixlore.dev>
In-Reply-To: <348973@nixpkgs.nixlore.dev>
References: <348973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348973#pullrequestreview-2372095913
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm not too sure about this. People use buildFHSEnv for all kinds of things besides steam and may expect some odd path such as `opt/` to exist inside.

At the minimum, this would need an override mechanism but I'm not sure we should set this by default.

Perhaps this could be two arguments:

1. A boolean to toggle the restricted set of pathsToLink, off by default but steam enables it
2. Additional pathsToLink
