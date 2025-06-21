From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podget: init at 1.0.0
Date: Sat, 21 Jun 2025 18:04:25 +0000
Message-ID: <418219.c2993701831@nixpkgs.nixlore.dev>
In-Reply-To: <418219@nixpkgs.nixlore.dev>
References: <418219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418219#issuecomment-2993701831
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem.

makeWrapper is the best option sometimes. (I'm not familiar enough with podget to say which way I'd go myself, here.)

Since it looks like podget is a single file, the main place makeWrapper may bite you is if podget has any undocumented dependencies or adds/changes dependencies in future releases. Since makeWrapper won't block the build, a human will have to notice (whether by reviewing changelog or diffs, or by hitting runtime errors). It looks like they document their dependencies more clearly than most shell projects, so hopefully the "undocumented" part won't be a problem.

If you run into trouble with it later, working through resholve's nags can help surface things to fix/patch in the makeWrapper approach.
