From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanta-agent: init at 2.9.0
Date: Thu, 05 Sep 2024 09:46:20 +0000
Message-ID: <335132.c2331079962@nixpkgs.nixlore.dev>
In-Reply-To: <335132@nixpkgs.nixlore.dev>
References: <335132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335132#issuecomment-2331079962
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some new info after an email exchange with someone at Vanta:

> I can confirm that NixOS is unfortunately not currently supported by the Vanta Agent. While the agent may technically show as running on your device, it won't be able to produce the full output from the doctor command, and will not be able to detect the security configurations it's designed to check for <...>
- the only thing from `vanta-cli doctor` that was failing was the "current version check" (which worked the first few dozen times, then it began to report an error with the Vanta servers)

> Because NixOS doesn't generate static UUIDs, your organization's Vanta instance is currently showing 119 duplicate entries of your machine in its Computers inventory. The Vanta agent creates entries based on the UUID, so when a monitored machine doesn't have one, it creates duplicates when the computer is power-cycled.
- this is referring to "the hardware UUID of the device", specifically `/sys/class/dmi/id/product_uuid`
- I experimented with two systems, one with a `product_uuid` and one without

> This hasn't resulted in any failing compliance tests yet, but I recommend just being prepared to provide your Vanta admins with proof of the <...> security configurations

so all in all, it might be simpler to just go the manual compliance check route
