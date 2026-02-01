From: "bornav" <bornav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: GPU Passthrough for Nvidia / AMD / Intel
Date: Sun, 01 Feb 2026 08:25:10 +0000
Message-ID: <288037.c3830608715@nixpkgs.nixlore.dev>
In-Reply-To: <288037@nixpkgs.nixlore.dev>
References: <288037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288037#issuecomment-3830608715
X-GitHub-Login: bornav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Xnyle Coming back to this, after months tried to retry using the "new" approach again, with all the old configs from back when i was trying it out, and seems to be working now(no clue why it was not working before).

There is an annoying issue however with this approach, when restarting the node
all pods that have nvidia-gpu resource are left in broken state and restarted, restarted ones work but there is leftover with `UnexpectedAdmissionError`

https://github.com/user-attachments/assets/5bf33467-8e21-4ec0-9dc6-ff402d85bb72

Message:          Pod was rejected: Allocate failed due to no healthy devices present; cannot allocate unhealthy devices nvidia.com/gpu-all, which is unexpected

so i think something is still not entirely stable as admissionerror should not happen
