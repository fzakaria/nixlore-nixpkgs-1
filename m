From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: EvalModules error messages tracking issue and feature requests
Date: Tue, 24 Dec 2024 11:21:02 +0000
Message-ID: <367882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367882
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Context

The NixOS Module System, which includes `lib.types`, `lib.options`, and `lib.modules`, provides a powerful set of tools for building and composing a domain-specific language (DSL) tailored to the needs of NixOS users. However, using the NixOS Modules remains unnecessarily difficult for many users.

A significant part of this challenge lies in the error messages generated during usage. These messages often lack descriptive context, failing to clearly identify the DSL-specific problem or suggest actionable fixes. While improvements have been made in recent years, there is still considerable room for enhancement in this area to improve the user experience and accessibility.

## Progress on Interface Improvements

Below is an overview of finished, ongoing, and proposed changes to the NixOS Module System's interface:
Please leave a comment if something is missing :heart: 

- Failed merging of options types doesn't indicate that `merging` failed. It simply states that the option is `already defined` but this is fine in some cases if the type can be merged and some other constraints are fullfilled.
- Referencing `specialArgs` in `imports` leads to infinite recursion if they are not defined. 
   While the trace contains the errorContext it is visually hard to parse
- Missing suggested fixes. Often errors don’t guide the user toward a resolution.
- Conflicts between options from two modules might not specify which modules or options are involved.
- Tracebacks with many irrelevant stack frames overwhelm the useful details.
- Inconsistent / hard to understand language (might also be a documentation problem?)  `declaration` vs `definition` vs `did you mean to define ...` vs  `you are trying to define a value` vs  `please set ...` vs `properly define this option` and so on.
- Better fallback error message in case `_file` is not set. Explain how to set it to improve error messages.
- Error messages may also improve if the modules are `composed` in a "better" way. (best practices ?) 
- tbd.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367882
