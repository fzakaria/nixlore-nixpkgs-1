From: "Sudokamikaze" <Sudokamikaze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/victoriametrics: Add ability to pass basicAuthPassword file
Date: Mon, 06 Jan 2025 13:42:45 +0000
Message-ID: <370996.c2573138536@nixpkgs.nixlore.dev>
In-Reply-To: <370996@nixpkgs.nixlore.dev>
References: <370996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370996#issuecomment-2573138536
X-GitHub-Login: Sudokamikaze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > It might be worth to add a release notes entry to make ppl aware of that improvement
> > > Edit: btw, nice catch I wasn't aware that VM server component also can handle basic auth, I was deploying vmauth for that on my setups. So maybe that worth mentioning, that people could remove vmauth on their single node server setups with that option (if they, like me, hadn't know that before)
> > 
> > 
> > Speaking specifically about vmauth - It is not limited to handling auth but also it can do loadbalancing and many more defined under https://docs.victoriametrics.com/vmauth/#use-cases
> > I woudn't want to instruct users what to do in the changelog, but only higligh new features so end-user could decide on their own.
> 
> That is true, but still on a single node setup (which I named explicitly) there is no load balancing and if for those setups vmauth is just used for (basic) authentication, then it _might_ me worth to switch. So I still think that my statement is valid. Tho I am not trying to enforce that mentioning. I was just thinking about that people might wonder for what that option should be used (like me) when using vmauth for authentication.

What if changelog highlights addition of new arguments with extensive description, for example:
```
* `service.victoriametrics` now has optional parameters `basicAuthUser` `basicAuthPasswordFile` to enable basic auth functionality of `victoriametrics` package 
```

Or for example:
```
* `service.victoriametrics` now has optional parameters `basicAuthUser` `basicAuthPasswordFile` to enable basic auth functionality of `victoriametrics` package.  Those options can be used for authentication on `victoriametrics` level as a replacement of `vmauth` used for single-instances as auth frontend
```

I think it's pretty self-explanatory changelog entry(?)
