From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Wed, 28 Feb 2024 20:53:13 +0000
Message-ID: <282377.c1969899279@nixpkgs.nixlore.dev>
In-Reply-To: <282377@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#issuecomment-1969899279
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think reverting the change is the way to go, as people who have already updated will now have to roll back those changes. What we may want to do is actually fix the `environment.etc` module to handle situations like this correctly, and then downgrade the assertion to a warning. This will allow both existing configuration and new-style configuration to coexist.
