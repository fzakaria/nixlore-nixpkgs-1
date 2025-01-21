From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nik4: init at 1.8
Date: Tue, 21 Jan 2025 11:06:45 +0000
Message-ID: <366194.c2604416913@nixpkgs.nixlore.dev>
In-Reply-To: <366194@nixpkgs.nixlore.dev>
References: <366194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366194#issuecomment-2604416913
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you think @autra ?

I think we should usually not package data, especially those data because they change quite often I'm sure. There are exceptions (proj reprojection grids I guess, even though it's probably debatable).

Considering that upstream's logic is to let the user downloading data via `get_external_data.py` and that you can specify the config, it seems the `external_data.yml` is just an example file. Because of that, I'm even more against packaging those data in the store: users may and will want *other* data. 

In short everything that is not in upstream repository should not be packaged imo. 	

However, we can package the script and the default config file (and even patch the script so that it defaults to this config file in the store if necessary).

For the derivation output, I'd package all relevant scripts in openstreetmap-carto/scripts in the `${out}/bin/` output (correctly wrapped so that they work out of the box in nixos). I don't see the point of having separate outputs for `get_external_data`. I don't think we need to wrap all these scripts now though, just package those you need today @Luflosi. 

For other files (styles? fonts if necessary?) I don't mind another output, but I wouldn't mind a folder in the main output, but I admit that the advantages of having different outputs or only one are not totally clear to me
