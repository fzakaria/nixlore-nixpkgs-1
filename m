From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 128.0.6613.137 -> 129.0.6668.58 (Linux)
Date: Sun, 22 Sep 2024 13:52:08 +0000
Message-ID: <343552.c2366799267@nixpkgs.nixlore.dev>
In-Reply-To: <343552@nixpkgs.nixlore.dev>
References: <343552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343552#issuecomment-2366799267
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CC @emilylange who helped me out with my last PR related to chrome update script.

@JohnRTitor Google Chrome and Chromium leverage something called partial rollouts.
You may have noticed how every release blog post states
> This will roll out over the coming days/weeks.

In the API this is represented as `fractionGroup` and `fraction`.
Note how the 3 release entries from the API you shared have the same `fractionGroup` (`195`) and their `fraction` sums up to `1` (`0.5` + `0.25` + `0.25` => `100%`).

Partial rollouts aren't a thing for Linux.
The values of `fractionGroup` and `fraction` are always `1` for Linux.

Feel free to copy the additional API parameters `ungoogled-chromium` uses upstream[^1]:
[`?filter=endtime=none,fraction%3E=0.5&order_by=version%20desc`](https://versionhistory.googleapis.com/v1/chrome/platforms/mac/channels/stable/versions/all/releases?filter=endtime=none,fraction%3E=0.5&order_by=version%20desc)

This will fix your issue.

fyi: The `chromium` update script, where parts of the `google-chrome` update script originate from, hasn't implemented handling for this because the `chromium` source builds are Linux-only and as such don't have them, as mentioned above. 

Hope that helps.

 [^1]: https://github.com/ungoogled-software/ungoogled-chromium/blob/77ed0175c9b3148f32983ceb077fb4fdcb6f7305/.github/workflows/new_version_check.yml#L28
