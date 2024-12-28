From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ISSUE_TEMPLATE: convert into YAML forms
Date: Sat, 28 Dec 2024 07:04:55 +0000
Message-ID: <368656.rc1898853501@nixpkgs.nixlore.dev>
In-Reply-To: <368656.rc1898785498@nixpkgs.nixlore.dev>
References: <368656@nixpkgs.nixlore.dev> <368656.rc1898785498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656#discussion_r1898853501
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/bug_report.yml b/.github/ISSUE_TEMPLATE/bug_report.yml
> @@ -0,0 +1,165 @@
> [...]
> +  - type: "textarea"
> +    id: "metadata"
> +    attributes:
> +      label: "System Metadata"
> +      description: "Please run `nix-shell -p nix-info --run \"nix-info -m\"` on a terminal and paste the output of that command here."
> +      placeholder: |
> +        - system: `"aarch64-linux"`
> +        - host os: `Linux 1.0.0, NixOS, 17.09 (Hummingbird), a31ce27`

My reasoning for that is maintainability. "Modern" is modern today, but outdated tomorrow. What happens in 2027 when a NixOS 24.11 example becomes "not modern"? These templates already add a burden to the Release Manager[^1], who will need to update the versions above; I didn't want the metadata to add to that, thus the nonsensical, outdated information in the example placeholder.

Besides, that placeholder will only be seen for a few seconds before the user pastes in the actual metadata; its only purpose is to show the general format of the metadata output.

[^1]: I'm also happy to do it myself, btw.
