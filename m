From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildOctavePackage: add passthru tests
Date: Sat, 31 May 2025 20:13:09 +0000
Message-ID: <411718.c2925685684@nixpkgs.nixlore.dev>
In-Reply-To: <411718@nixpkgs.nixlore.dev>
References: <411718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411718#issuecomment-2925685684
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds, this is a good addition, but won't really catch much. From my experience, Octave packages usually fail either when they are compiled (if they are compiled) and repackaged into the `octavePackage`'s tarball output or during use. This install test is a good first smoke test, but will not capture breaking issues in the final environment itself. I think we should add another `passthru` test that runs the package's unit tests.

We can only run the unit test in an Octave environment (`octave.withPackages`) because the tests must be run through Octave after the package is loaded. 

During my maintenance of the `octavePackages` set, I have put together a little Bash script to pull a r-ryantm auto-update and run the package's unit test, which builds the updated package (`buildOctavePackage`), makes an Octave environment (`octave.withPackages`), and runs the package's unit tests, putting the results in a log file for inspection.

```bash
nix-shell -I "nixpkgs=$(pwd)" -p "octave.withPackages (os: with os; [ ${pkg} ])" \
          --command "octave-cli --eval 'pkg test ${pkg}'" > "./test-logs/${pkg}-test.log"
```

The `--command` portion starts Octave, loads the requested package, then runs its unit tests.

Do you think you could add the above `--command` stuff to your PR too?
