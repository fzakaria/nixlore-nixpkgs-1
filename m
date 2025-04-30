From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsupermesh: init at 2025.3.0
Date: Wed, 30 Apr 2025 20:45:20 +0000
Message-ID: <403098.c2843237500@nixpkgs.nixlore.dev>
In-Reply-To: <403098@nixpkgs.nixlore.dev>
References: <403098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403098#issuecomment-2843237500
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like some tests are failing in the checkPhase

missing nativeCheckInputs = [ mpiCheckPhaseHook ];
the test require 4 cores thus fail on some machine with cores less than 4
export PRTE_MCA_rmaps_default_mapping_policy=node:oversubscribe will solve this
