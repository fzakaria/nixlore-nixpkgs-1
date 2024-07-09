From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: lib.composeExtensions reference to overlays
Date: Tue, 09 Jul 2024 06:22:06 +0000
Message-ID: <325479.c2216681838@nixpkgs.nixlore.dev>
In-Reply-To: <325479@nixpkgs.nixlore.dev>
References: <325479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325479#issuecomment-2216681838
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I also realized that understanding overlays is pretty much impossible on their own without also understanding fix ( and later extends). 

I just had this idea of a learning path when explaining the concept:
(Initially it is not necessary to understand `extends`, which makes it easier to understand)

Imagine to use overlays like this. (Which is much simpler to understand before bringing in `extends`)

`fix (flip extensions { /*Initial Prev Set*/ } )`

If your initial doesn't  depend on `final:`

Otherwise we could write 

`fix (final: extensions final { /*Initial Prev Set*/ } )`

Which is equivalent to

`lib.fix ( lib.extends extensions original  );`
where 
`original = final: { /*Initial*/ }`
