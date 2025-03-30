From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netatalk: cannot create afp files
Date: Sun, 30 Mar 2025 03:39:51 +0000
Message-ID: <389617.c2764366904@nixpkgs.nixlore.dev>
In-Reply-To: <389617@nixpkgs.nixlore.dev>
References: <389617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389617#issuecomment-2764366904
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> services.netatalk = {
>     enable = true;
>     settings = {
>       Global = {
>         "mimic model" = "TimeCapsule6,106";
>         "vol db path" = "/etc/netatalk/afp_voluuid.conf";
>         "signature" = "9531702322137189";
>         "server name" = "Hemulen";
>       };
>       Homes = {
>         "basedir regex" = "/home";
>         path = "netatalk";
>       };
>     };
>   };

shouldn't this be `vol dbpath`? See: https://www.mankier.com/5/afp.conf#Explanation_of_Global_Parameters-Miscellaneous_Options .

Maybe specifying  `--localstatedir` at compile time to something writeable like `/var` helps. See: https://github.com/Netatalk/netatalk/blob/dd502eb6396f974a0fe89260774d72532054c0e3/NEWS.md?plain=1#L230

@jcumming What do you think?
