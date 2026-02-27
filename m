From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ceph PyO3 tracking issue
Date: Fri, 27 Feb 2026 22:09:52 +0000
Message-ID: <380823.c3975377009@nixpkgs.nixlore.dev>
In-Reply-To: <380823@nixpkgs.nixlore.dev>
References: <380823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380823#issuecomment-3975377009
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a quick status update on the PyO3 topic in general:

- [Ceph Tentacle (20) has merged the PyO3 workaround](https://redirect.github.com/ceph/ceph/pull/66794)
- the code has only hit the *tentacle* branch, and is not contained in 20.2.0 or even 20.3.0 (which is unreleased as of writing)
- the PR diff can be cleanly applied on top of 20.2.0
- since there are changes made to the Python code, adding `patches = [ … ]` to the *ceph* package is not enough since those patches (as of now) are not propagated to the *buildPythonPackage* part
- PyO3 officially supports Python 3.13, however PyO3 support for Python isn't the issue, the [lack of subinterpreter support](https://redirect.github.com/PyO3/pyo3/issues/576) is
- and furthermore if I understand correctly then the subinterpreters are *used* by Ceph, while PyO3 is *used* by other modules such as *cryptography*; [*cryptography* is stalled until PyO3 implements support](https://redirect.github.com/pyca/cryptography/issues/12080#issuecomment-2510211091), [it was stated on the PyO3 side that changes in client code will likely be required](https://redirect.github.com/PyO3/pyo3/issues/576#issuecomment-1574360683), so given that *cryptography* is waiting for PyO3 I think it is safe to assume that a definite solution not yet ready
- on the other hand the [existing Ceph workaround is in active use in other projects](https://redirect.github.com/PyO3/pyo3/issues/3451#issuecomment-3397076966), meaning the only viable way forward right now is to ship that workaround via a backport

And a quick list of everything currently ongoing which is related to this tracking issue:

- #494887: does not touch on PyO3 related issues at the moment (does however implement some of the patterns put forth in #490276)
- #494583: has the PyO3 shenanigans required to bump to Python 3.12, but is a rather large change (and does things slightly differently)
- #455889: includes many improvements, notably [lacks the PyO3 patching for the Python sources though](https://github.com/NixOS/nixpkgs/pull/455889/changes#r2467430523)
- #443671: does not include the PyO3 patching either
- FWIW (read: opinions here): I think the changes from #494583 are good in regards to maintaining the whole thing and it makes the patching easier in general, so on top of that we can then implement the changes from #494887, #490276, and #455889. By doing so we get the upstream Ceph workaround for the subinterpreter issue which should stay viable in the long-term, basically solving this issue for a long time, hopefully.

Some more opinions: I think we can postpone any PRs which do not solve the PyO3 issue, since solving the PyO3 matter is a prerequisite for [bumping the Python version which to me seems to be generally required at this point](https://github.com/NixOS/nixpkgs/issues/493884). Whether we bump Ceph to 20.2.0 (or higher) in the same breath or not is largely inconsequential since our current issues are tied to *nixos-unstable*, meaning 25.11 is going to be phased out in its current state, hence we're free to introduce the bump. The only thing to keep in mind with that is that we should focus on shipping a solution, however since 20.2.0 looks superficially easier to ship with backports I don't think we need to prepare a backup plan using 19.2.3.
