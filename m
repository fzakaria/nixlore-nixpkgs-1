From: "yelite" <yelite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] remarshal_0_17: init at 0.17.1; pkgs.formats.yaml_1_1: rename from pkgs.formats.yaml
Date: Mon, 18 Nov 2024 04:40:37 +0000
Message-ID: <354687.c2481939835@nixpkgs.nixlore.dev>
In-Reply-To: <354687@nixpkgs.nixlore.dev>
References: <354687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354687#issuecomment-2481939835
X-GitHub-Login: yelite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR! This fixes my home assistant setup too, which has error message 
> `expected str for dictionary value @ data['conditions'][0]['state']. Got False`. 

`state: 'on'` got unquoted by the recent remarshal change. In yaml 1.1, unquoted `on` is a boolean value `true`. Just leaving a note here so people who face the same problem can find this.
