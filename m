From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Wed, 27 Nov 2024 09:23:05 +0000
Message-ID: <287923.c2503349310@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2503349310
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding (could not reply there) https://github.com/NixOS/nixpkgs/pull/357000#issuecomment-2501831870
> 
> Legal notice was added as my train of thought went, let's add all the cli options as explicit options, and let all the rest just be set through the rfc42 style settings. (Legal notice I think might have just showed up in a log as an option and not necessarily in the help message).  I do think the config file takes presidence over launch flags though.  

I like the idea but my first idea would be allowing arbitrary command line arguments, especially because some can take custom values right


> My take on the config file was that it should probably just stay mutable, and either apply a diff of changes like discussed above, or just override the config at service relaunch. (Thought I will not argue against anyone or any work done) 

what I atm believe to be the ideal would be the applying a diff over the existing ( remaining mutable file ) approach but don't yet know how to approach this in a reliable way

applying changes at the relaunch of the service is an approach I don't have as much confidence in but if others can vouch for known good approach to it I'd like to look into it some more

> Edit: in my testing the config file seemed to be properly owerwritten at least on rebuild if you changed options in the settings. 

love some more confirmation on that! had others confirm it to me personally earlier but haven't gotten consistency with it myself though I haven't given it a proper test in a good while


> Edit: would be cool to see a nixos native way of binding a interface with systemd, if one doesn't fully trust the binding innside qbittorrent. (At least think systemd had options for this) 

great point, definitely something to look into

> I'd be happy to contribute some tests or other work, when I get the time again. 

sweet! would love to have your view on how and what should be tested!
