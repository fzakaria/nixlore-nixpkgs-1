From: "ethernet-gravy" <ethernet-gravy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```onedrive v2.5.3``` service does not exist
Date: Wed, 11 Dec 2024 02:14:59 +0000
Message-ID: <363336.c2533466618@nixpkgs.nixlore.dev>
In-Reply-To: <363336@nixpkgs.nixlore.dev>
References: <363336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363336#issuecomment-2533466618
X-GitHub-Login: ethernet-gravy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So setting it to nixpkgs-unstable, setting the option to off, rebuilding, clearing the store, setting the option to on, rebuilding fixed the "same version with two hashes" issue:
![image](https://github.com/user-attachments/assets/5dc5a4c4-c984-432c-8f6d-8ad3c1cd17af)
But then I see the same issue with onedrive service not being found. There is a onedrive-launcher.service that is supposed to launch onedrive.service: but I see that it could not find the service it was looking for:
![image](https://github.com/user-attachments/assets/06141682-4295-474f-84b3-d1ff6fa2f37e)


So I navigated to the nix store path for onedrive.service:
![image](https://github.com/user-attachments/assets/3f3500fa-993f-434f-9796-1a282a85c840)
I suspected that this name could have been a typo. I looked at the ```package.nix``` file for onedrive and I noticed a commit (d2428f7) that could possibly explain this:
![image](https://github.com/user-attachments/assets/8997915e-9234-4d43-9f0d-4d90f87c33a4)
This was an addition recently and I wasn't able to find anything similar before. Could this have been a typo? Should it be ```onedrive@onedrive.service```?
