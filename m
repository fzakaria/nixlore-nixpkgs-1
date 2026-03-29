From: "rupel190" <rupel190@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasticity: changing units from meters does not work
Date: Sun, 29 Mar 2026 21:54:20 +0000
Message-ID: <403992.c4151163641@nixpkgs.nixlore.dev>
In-Reply-To: <403992@nixpkgs.nixlore.dev>
References: <403992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403992#issuecomment-4151163641
X-GitHub-Login: rupel190
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that resolving the unit change issue distilled to `chmod -R u+rw ~/.plasticity/`!


At some point during debugging clicking the unit/millimeters button gave me: 
`[713899:0329/233323.632843:INFO:CONSOLE(347)] "Uncaught Error: EACCES: permission denied, open '/home/rupel/.plasticity/config/v2/settings.json'", source: node:internal/fs/utils (347)`.

That basically solved all the interface issues like navigation preset or color changes - in retrospect obviously so! I'd just be curious why the permissions were off in the first place.
