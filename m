From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] valhalla: 3.4.0 -> 3.5.1
Date: Sun, 02 Feb 2025 20:46:07 +0000
Message-ID: <375449.c2629548607@nixpkgs.nixlore.dev>
In-Reply-To: <375449@nixpkgs.nixlore.dev>
References: <375449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375449#issuecomment-2629548607
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In testing #375451, I see valhalla is also broken in a similar-but-different way. I assume the easiest way to fix valhalla is to update it to 3.5.1? In which case, we presumably have two options to get osmscout-server building and working:
1. Identify the valhalla commits since which allow it to build with gcc14, keep nixpkgs' valhalla on 3.4 for now, with the commits applied as patches
2. Update valhalla to 3.5.1, adapt osmscout-server's [valhalla.json-3.4.0](https://github.com/rinigus/osmscout-server/blob/master/data/valhalla.json-3.4.0) to make valhalla.json-3.5.1 and submit it to osmscout-server (this is basically what I ended up doing for the valhalla 3.4 update).

If it was just the valhalla update that was breaking osmscout-server, I would probably go with option 1 to start with. However, as osmscout-server is already broken, I don't really mind which route we take, as long as we try not to leave it buildable-but-broken for too long.
