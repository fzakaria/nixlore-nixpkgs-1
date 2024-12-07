From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] adjustor: init at 3.6.1
Date: Sat, 07 Dec 2024 18:03:40 +0000
Message-ID: <347279.c2525263443@nixpkgs.nixlore.dev>
In-Reply-To: <347279@nixpkgs.nixlore.dev>
References: <347279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347279#issuecomment-2525263443
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how to tackle adjustor's energy management feature, since it does different things depending on the hardware you run it on.

On [handhelds](https://github.com/hhd-dev/adjustor?tab=readme-ov-file#energy-management-in-handhelds) it emulates power-profiles-daemon, while on [everything else](https://github.com/hhd-dev/adjustor?tab=readme-ov-file#energy-management-in-other-computers) it uses it. ~~Since there's no way to only disable energy management without disabling TDP control entirely,~~ right now I think the thing to do is add an option (`adjustor.energyManagement`) that disables ppd when enabled, and assures handheld-daemon starts after ppd when disabled. That way we'll avoid conflicting with ppd unless the user wants to use the energy management feature.

EDIT: Energy management can be disabled separately, very first option too so I'm not sure how I missed it :sweat_smile:
