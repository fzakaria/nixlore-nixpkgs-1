From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add copy_to_tmp_dir to machines helper functions
Date: Fri, 07 Jun 2024 09:00:13 +0000
Message-ID: <317806.c2154404544@nixpkgs.nixlore.dev>
In-Reply-To: <317806@nixpkgs.nixlore.dev>
References: <317806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317806#issuecomment-2154404544
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @therishidesai 

Thank you for you pull request. I appreciate the effort you put into adding the new `copy_to_tmp_dir` method for test Machines.

After careful consideration, I believe that introducing this new method is not necessary for the following reasons:

1. Redundancy and Code Duplication: The new `copy_to_tmp_dir` method duplicates much of the existing `copy_from_vm method`, with only one minor difference. This kind of code duplication leads to increased maintenance effort and potential inconsistencies over time.
2. Existing Functionality: Users can achieve the same results using existing commands within the VM, such as running `machine.succeed("cp some/file /tmp/share/")`. This approach leverages existing functionality without adding new methods, keeping the codebase clean. Please also note that VMs keep their disk state, too, if you set the driver flags accordingly. So you don't even have to copy in all cases.

Given these points, I recommend closing this pull request to maintain a streamlined and maintainable codebase. I appreciate your understanding and am grateful for your ongoing contributions.

Thank you again for your efforts and collaboration.
