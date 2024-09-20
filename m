From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add support for building fully dm-verity protected images with systemd-repart
Date: Fri, 20 Sep 2024 15:14:50 +0000
Message-ID: <343252.r2318584696@nixpkgs.nixlore.dev>
In-Reply-To: <343252@nixpkgs.nixlore.dev>
References: <343252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343252#pullrequestreview-2318584696
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's an infrec architectural loop.

If you are using image repart to create an ESP with a UKI reference, the intermediate image will reference that UKI reference which is overriden to point to the new UKI _with_ the intermediate image reference.

Causing an infinite recursion. I am not sure what is the easiest here.
