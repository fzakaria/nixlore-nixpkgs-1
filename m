From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Nixos render docs split pages
Date: Sun, 15 Jun 2025 19:07:17 +0000
Message-ID: <409083.r2930289448@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083#pullrequestreview-2930289448
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Pretty impressive work, well done :partying_face: 

Would it be possible to add the `into-file`  into a seperate index / structure file.
Like a `toc.toml` or `nav.toml` (yaml / json / whatever)

I am a very big opponent of the way how we currently do composition. By that i mean that every file is recursively composed by `include` statements solely. If now every include is also able to specify `into-file` that would add a lot more complexity. With the current structure it is already impossible for humans to perceive the whole structure of the docs. I am proposing that we should try to work towards an index like file that describes the output, rather than the files self-composing and self-defining their state.

cc @fricklerhandwerk I know that include statements are a feature we added for 'deduplication' of repetitous phrases like:
"Warning you should not do this, do that instead" which is a nice thing and i am not proposing to discard that.
I am highlighting the problem that we are currently using that feature for composition, (not deduplication) which is subideal and creating problems, because humans cannot recursively parse include statements in files. And that makes it very hard to maintain the overall structure and review structural changes.
