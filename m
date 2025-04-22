From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services/matrix-synapse: matrix-synapse-register_new_matrix_user is passed multiple config files
Date: Tue, 22 Apr 2025 13:51:04 +0000
Message-ID: <398899.c2821404614@nixpkgs.nixlore.dev>
In-Reply-To: <398899@nixpkgs.nixlore.dev>
References: <398899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398899#issuecomment-2821404614
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I do think it's not entirely weird to have e.g. the shared secret for registration in its own config file that's not managed by Nix, so just omitting those sounds wrong.

Then again, I don't see why synapse happily accepts multiple config files whereas register_new_matrix_user doesn't? Perhaps it's sufficient already to just do `action="append"` in the CLI parser and then load/merge all yaml files? Would you mind filing a bug upstream for this? :)
