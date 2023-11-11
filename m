From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] WIP: python3Packages.pytestCheckXfailHook: init
Date: Sat, 11 Nov 2023 23:49:43 +0000
Message-ID: <264175.c1806946380@nixpkgs.nixlore.dev>
In-Reply-To: <264175@nixpkgs.nixlore.dev>
References: <264175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264175#issuecomment-1806946380
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed an update where i generalized `pytestCheckNetworkXfailHook` into `pytestCheckXfailHook`, but with a bunch of network defaults set. I also pulled the post-failure logic from gradio into this pytest hook. Building pytorch takes a while, so i've yet to fully test this. EDIT: tested

It now has four configuration options:

`pytestXfailEndpoints`
: endpoints to replace with `pytest.xfail()`, overrides the defaults

`pytestExtraXfailEndpoints`
: endpoints to replace with `pytest.xfail()`, is appended to the defaults

`pytestXfailExceptions`
: exceptions endpoints to post-failure mark as xfailed, overrides the defaults (currently empty) 

`pytestExtraXfailExceptions`
: exceptions endpoints to post-failure mark as xfailed, is appended to the defaults (currently empty) 

I also moved the logic into a `autouse` pytest fixture which spans the whole test session. This ensures `pytest-parallel` and `pytest-xdist` runs it properly
