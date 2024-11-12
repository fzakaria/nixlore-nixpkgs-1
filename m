From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hypridle: only run the service on Hyprland
Date: Tue, 12 Nov 2024 13:10:48 +0000
Message-ID: <355416.r2429556170@nixpkgs.nixlore.dev>
In-Reply-To: <355416@nixpkgs.nixlore.dev>
References: <355416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355416#pullrequestreview-2429556170
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a good way to check for Hyprland's existence.
Take the scenario where a user logs into Hyprland, closes it, and then logs into another compositor/DE/WM. The directory will still exist until the next boot (or whenever it is removed), and hypridle will start every time, even on sessions where it may be unwanted.
