From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot boot EFI image in shielded for google compute engine
Date: Fri, 01 Mar 2024 11:18:11 +0000
Message-ID: <292521.c1973004456@nixpkgs.nixlore.dev>
In-Reply-To: <292521@nixpkgs.nixlore.dev>
References: <292521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292521#issuecomment-1973004456
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Shielded VMs require secure boot](https://cloud.google.com/compute/shielded-vm/docs/shielded-vm). There is a guide on [how to create custom shielded VM images](https://cloud.google.com/compute/shielded-vm/docs/creating-shielded-images#gcloud). I didn't set up certificates as they were marked as "optional".

> Note that pk, keks, dbxs and dbs are optional fields. 

I have no real understanding of secure boot, but my assumption is that because it's possible to upload your own keys to google, it should be possible to sign the image somehow with those keys. IINM the goal is to ensure that the VM starting is the one created from your image and doesn't have something like a rootkit or was infected during a run and restarted with something like a rootkit.

But no idea...
