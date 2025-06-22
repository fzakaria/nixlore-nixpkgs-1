From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows: log rate limits consistently
Date: Sun, 22 Jun 2025 20:30:21 +0000
Message-ID: <419080.r2948323014@nixpkgs.nixlore.dev>
In-Reply-To: <419080@nixpkgs.nixlore.dev>
References: <419080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419080#pullrequestreview-2948323014
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This should be useful data. Ironically, at the cost of two requests per fun :joy: 

---

> This will give us a better idea about:
> 
> * Which jobs use the most API calls and can possibly be made more efficient.
> * Which rate limits apply exactly to which tokens.

Note that while this _will_ give us a better idea, it still won't be perfect...

We will never know confidently how much of the ratelimit used up while the job was running was used _by_ this run, because other runs workflows would be running concurrently, using up the same ratelimit.

E.g. workflow A might make 5 requests, but if something else is running at the same time, also making requests, then the ratelimit might go down by (say) 15 during the span of its run, even though only 5 were made by workflow A.

---

Regardless of the above caveats, this is still more info than we have currently and it will help with investigating https://github.com/NixOS/nixpkgs/pull/418504#issuecomment-2994388463.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
