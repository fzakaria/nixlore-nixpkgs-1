From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: 1.17.3 -> 1.17.4
Date: Wed, 11 Sep 2024 08:15:20 +0000
Message-ID: <341160.c2342964192@nixpkgs.nixlore.dev>
In-Reply-To: <341160@nixpkgs.nixlore.dev>
References: <341160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341160#issuecomment-2342964192
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
┏━ Dependency Graph:
┃          ┌─ ✔ package.json 
┃       ┌─ ✔ pyright-root-1.17.4-npm-deps ⏱ 4s
┃    ┌─ ✔ pyright-root-1.17.4 ⏱ 12s
┃    │  ┌─ ↓ ✔ docify-unstable
┃    ├─ ✔ docstubs ⏱ 24s
┃    │     ┌─ ↓ ✔ nodejs-install-executables
┃    │  ┌─ ↓ ✔ npm-install-hook
┃    │  ├─ ↓ ✔ npm-config-hook
┃    │  ├─ ✔ pyright-internal-1.17.4-npm-deps ⏱ 12s
┃    ├─ ✔ pyright-internal-1.17.4 ⏱ 22s
┃ ┌─ ✔ basedpyright-1.17.4-npm-deps ⏱ 5s
┃ ✔ basedpyright-1.17.4 ⏱ 1m32s
┣━━━ Builds          │ Downloads        │ Host                            
┃        │ ✔ 8 │     │     │      │     │ localhost                       
┃        │     │     │     │ ↓ 39 │     │ https://cache.nixos.org         
┗━ ∑ ⏵ 0 │ ✔ 8 │ ⏸ 0 │ ↓ 0 │ ↓ 39 │ ⏸ 0 │ Finished at 10:13:35 after 2m30s

$  cat << EOF > test.py; ./result/bin/basedpyright --version; ./result/bin/basedpyright test.py
import sys

if sys.platform == "win32":
    a = "a" + 1

print(3)
noprint(3)

EOF
basedpyright 1.17.4
based on pyright 1.1.380
/home/kiike/projects/nixpkgs-master/test.py
  /home/kiike/projects/nixpkgs-master/test.py:4:5 - error: Type of "a" is unknown (reportUnknownVariableType)
  /home/kiike/projects/nixpkgs-master/test.py:4:9 - error: Operator "+" not supported for types "Literal['a']" and "Literal[1]" (reportOperatorIssue)
  /home/kiike/projects/nixpkgs-master/test.py:7:1 - error: "noprint" is not defined (reportUndefinedVariable)
3 errors, 0 warnings, 0 notes
```
cc @GaetanLepage
