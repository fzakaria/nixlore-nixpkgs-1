From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: use rfc42 for nginx virtualhosts
Date: Fri, 11 Oct 2024 13:56:05 +0000
Message-ID: <346272.c2407471401@nixpkgs.nixlore.dev>
In-Reply-To: <346272@nixpkgs.nixlore.dev>
References: <346272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346272#issuecomment-2407471401
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem here is that nginx configuration is pretty powerful and I'm not sure if we can push it into an RFC42-like format. For instance, how would you model

* if clauses
* arbitrarily many arguments (including, but not only named arguments - for instance `proxy_cache_path path [levels=levels] ...`)
* ordering (yes, we already have `priority` for locations, but I'm pretty sure there are far more ordering-sensitive constructs and when migrating an existing sufficiently complex config to an rfc42 config, you'll have to carefully add `priority` to ~everything or hunt subtle behavior changes for the next few months).

Regarding `proxyPass`: if you search for `proxy_pass` in the option search, you'll immediately see that `proxyPass` is the relevant option in our module system and in my experience, that's the way beginners are looking for options anyways.
