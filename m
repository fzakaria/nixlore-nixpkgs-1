From: "andrei-ng" <andrei-ng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: 0.1.18 -> 0.3.0
Date: Sat, 21 Dec 2024 11:00:24 +0000
Message-ID: <323788.c2558083674@nixpkgs.nixlore.dev>
In-Reply-To: <323788@nixpkgs.nixlore.dev>
References: <323788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323788#issuecomment-2558083674
X-GitHub-Login: andrei-ng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, it looks like this is kind of strange. I couldn't get it to work with `--no-default--features`...
> 
> @andrei-ng do you know of a way to gate the `kaliedo` feature?

@EricLBuehler 

Somehow, I missed this last message/question. If `kaleido` feature is not specified, there should be no Kaleido download initiated.

Anyhow, I came round to this issue and I have changed the implementation which is basically in line with the earlier discussion. Users can now opt in to manually provide the path to the binary as an environment variable, `KALEIDO_PATH` , if static export image features are required. This is currently available on latest `main` and soon will make it into the latest release. This option is explained succinctly in the [Readme](https://github.com/plotly/plotly.rs?tab=readme-ov-file#kaleido-external-dependency)
