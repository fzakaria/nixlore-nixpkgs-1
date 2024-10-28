From: "Ben-PH" <Ben-PH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: rewrite env building
Date: Mon, 28 Oct 2024 18:14:12 +0000
Message-ID: <351928.r2399791560@nixpkgs.nixlore.dev>
In-Reply-To: <351928@nixpkgs.nixlore.dev>
References: <351928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351928#pullrequestreview-2399791560
X-GitHub-Login: Ben-PH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just an outsider looking in and offering what I hope is contstructive and valuable criticism.

The main overall design/impl feedback I have is that there seems to be a lot of `iter -> hashmap -> iter -> ...`. You might be able to just have it as an iter from beginning to the end, and never even need to collect into a struct.
