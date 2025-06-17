From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflow/labels: fix approved-by-maintainer label
Date: Tue, 17 Jun 2025 11:05:22 +0000
Message-ID: <417463.c2979927443@nixpkgs.nixlore.dev>
In-Reply-To: <417463@nixpkgs.nixlore.dev>
References: <417463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417463#issuecomment-2979927443
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It was working hourly since yesterday without a problem and if anything, increasing the frequency to 10 minutes will only do the _same_ number of API requests, but spread out evenly across the full hour. So increased frequency should actually serve as some kind of throttling, at least regarding peak API requests.

Agreed.

I'm not sure how GitHub calculate their API limits, but sometimes there's weight given to how quickly requests are coming in. If so, spreading them out should help.

It's also possible they have multiple "levels" of limit; e.g. an hourly limit, daily limit, monthly limit, etc. I'd have to look into the docs to see if this is the case, but if it is it is plausible that we will run into e.g. a daily limit having been fine with our hourly limit.

I don't think that's what happened in this case, because we were able to send requests again _soon_ after running into the limit.

EDIT: ah, you addressed this in your _Edit2_.
