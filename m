From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thrive: init at 1.9.0
Date: Mon, 18 May 2026 23:41:58 +0000
Message-ID: <521762.patch.6fdb1ad63ad5@nixpkgs.nixlore.dev>
In-Reply-To: <521762@nixpkgs.nixlore.dev>
References: <521762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521762/commits/6fdb1ad63ad51b7e37c04838ea3adba3270d2cd9
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build both the AVX and non-AVX native libraries so the game can use AVX
on CPUs that support it, and fall back to the non-AVX library otherwise.

Use fetchpatch for the upstream fixes for GCC, ARM Linux and Apple clang
instead of local patches and substitutions.
---
 pkgs/by-name/th/thrive/deps.json   | 577 +++++++++++++++++++++++++++++
 pkgs/by-name/th/thrive/package.nix | 373 +++++++++++++++++++
 2 files changed, 950 insertions(+)
 create mode 100644 pkgs/by-name/th/thrive/deps.json
 create mode 100644 pkgs/by-name/th/thrive/package.nix

diff --git a/pkgs/by-name/th/thrive/deps.json b/pkgs/by-name/th/thrive/deps.json
new file mode 100644
index 000000000000..64d268890771
--- /dev/null
+++ b/pkgs/by-name/th/thrive/deps.json
@@ -0,0 +1,577 @@
+[
+  {
+    "pname": "AngleSharp",
+    "version": "1.10.5",
+    "hash": "sha256-lMBipLq1tnfiKTfTOJwWG/JOHei2EiTKPhit+Ni4whs="
+  },
+  {
+    "pname": "Arch.LowLevel",
+    "version": "1.1.5",
+    "hash": "sha256-wpJGGWKd2yUWJEej43Ydihn1MXwAJwGOFFiAQL7+Q+Y="
+  },
+  {
+    "pname": "BenchmarkDotNet",
+    "version": "0.15.8",
+    "hash": "sha256-p8OABHbjq3CbeR5QaG8dmNgDBSgu+jBReXU+0q12u1g="
+  },
+  {
+    "pname": "BenchmarkDotNet.Annotations",
+    "version": "0.15.8",
+    "hash": "sha256-9mfcPuHk6ui2L5RZI7U0D8DLvLr7JGAkiwN7rbdtT3Y="
+  },
+  {
+    "pname": "Collections.Pooled",
+    "version": "2.0.0-preview.27",
+    "hash": "sha256-Z86LCilvP1ilZuegey/0vlK5kmgLqOzxISsG8n4KrfA="
+  },
+  {
+    "pname": "CommandLineParser",
+    "version": "2.9.1",
+    "hash": "sha256-ApU9y1yX60daSjPk3KYDBeJ7XZByKW8hse9NRZGcjeo="
+  },
+  {
+    "pname": "CommunityToolkit.HighPerformance",
+    "version": "8.2.2",
+    "hash": "sha256-sQ/p8t2vT1av/2CxjI27tNIVpmtUwhERLXRrIugMn08="
+  },
+  {
+    "pname": "CommunityToolkit.HighPerformance",
+    "version": "8.4.2",
+    "hash": "sha256-IgDfOixA81NSrmXaFwx9jAb4jCOQ3s+hsC8qulV/AB0="
+  },
+  {
+    "pname": "coverlet.collector",
+    "version": "10.1.1",
+    "hash": "sha256-F0O0zDHnAzm6egECpM/PG2MPuVIaVdpgOTUZVyRh1cI="
+  },
+  {
+    "pname": "Diff.Match.Patch",
+    "version": "3.0.1",
+    "hash": "sha256-H7keF4jl1P4rWJg/AvY9oYNwcS3MtnbXzAi0GQEBd9U="
+  },
+  {
+    "pname": "DiffPlex",
+    "version": "1.9.0",
+    "hash": "sha256-ozj2ME8fTj3AXMUguIqI45ecLS41WnOETCxCG6bDeo4="
+  },
+  {
+    "pname": "FSharp.Core",
+    "version": "5.0.0",
+    "hash": "sha256-HYn+BzwplXow+tl9ziT5MHYcMmuWonqczReUxHKaEoM="
+  },
+  {
+    "pname": "gdUnit4.api",
+    "version": "5.1.0-rc6",
+    "hash": "sha256-BIOBWyNxbdzPIMjjtTYON+NsMyjve6hDYZuE3n5W7pY="
+  },
+  {
+    "pname": "gdUnit4.api",
+    "version": "5.1.0-rc7",
+    "hash": "sha256-qqbgmt7FntEWUmfxPrSvmnWSMrsDgrhd3J2FEgLU0ag="
+  },
+  {
+    "pname": "gdUnit4.test.adapter",
+    "version": "3.2.0",
+    "hash": "sha256-7iteyffQtQmCxjIHeOA3lHLfj4sJtyXkazN2vZQ2Jlk="
+  },
+  {
+    "pname": "Gee.External.Capstone",
+    "version": "2.3.0",
+    "hash": "sha256-wdYT/F8SLL72OIVv/Q/hfLMfhlWMnhDNCTWx+wWlPoU="
+  },
+  {
+    "pname": "Godot.NET.Sdk",
+    "version": "4.7.2",
+    "hash": "sha256-Z5/pxnNsoZQ7BnMqxRE/UMJI6gKAWT/32wiBS3IFess="
+  },
+  {
+    "pname": "Godot.SourceGenerators",
+    "version": "4.7.2",
+    "hash": "sha256-1vUbZvoXVQvPy8OKrjQOcfHHKYskI23wk15O3NZ0VL4="
+  },
+  {
+    "pname": "GodotSharp",
+    "version": "4.7.0",
+    "hash": "sha256-+z+6SBwf/6LFnBRhGomd7j6wywcyiPDC5+umrhDzrfg="
+  },
+  {
+    "pname": "GodotSharp",
+    "version": "4.7.2",
+    "hash": "sha256-+iwW5s5rjTyJAbvK/xWVZdxzJn74QGh9IBUh4I9l4Ok="
+  },
+  {
+    "pname": "GodotSharpEditor",
+    "version": "4.7.2",
+    "hash": "sha256-X29rwmPebDQ8wXQ2ToKO89E7qEXdFOBJ+oNne2oHWss="
+  },
+  {
+    "pname": "Humanizer.Core",
+    "version": "2.14.1",
+    "hash": "sha256-EXvojddPu+9JKgOG9NSQgUTfWq1RpOYw7adxDPKDJ6o="
+  },
+  {
+    "pname": "Iced",
+    "version": "1.21.0",
+    "hash": "sha256-0xYTYX4935Ejm7yUqMWHhJtCNuj4oqK6Weojl6FIfHo="
+  },
+  {
+    "pname": "JetBrains.Annotations",
+    "version": "2026.2.0",
+    "hash": "sha256-409CskrdaICXUplGs9sNplfTJfYElllVwIQwoDWfdmk="
+  },
+  {
+    "pname": "Karambolo.PO",
+    "version": "1.13.0",
+    "hash": "sha256-NdHweZGQRi6yAIvxcoUT75pu/crHO2DwQouagx5rqAw="
+  },
+  {
+    "pname": "Microsoft.Bcl.AsyncInterfaces",
+    "version": "1.1.0",
+    "hash": "sha256-QYVojfqSZKbF8P6D/aacfxfumMaRUD9SEEQbzw73Bbc="
+  },
+  {
+    "pname": "Microsoft.Bcl.AsyncInterfaces",
+    "version": "8.0.0",
+    "hash": "sha256-9aWmiwMJKrKr9ohD1KSuol37y+jdDxPGJct3m2/Bknw="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Analyzers",
+    "version": "3.11.0",
+    "hash": "sha256-hQ2l6E6PO4m7i+ZsfFlEx+93UsLPo4IY3wDkNG11/Sw="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Analyzers",
+    "version": "3.3.4",
+    "hash": "sha256-qDzTfZBSCvAUu9gzq2k+LOvh6/eRvJ9++VCNck/ZpnE="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Analyzers",
+    "version": "5.9.0",
+    "hash": "sha256-Oh/37B3mV4HUfJxgdC9xY6TpzpwJxwHNggLe2aINSZU="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Common",
+    "version": "4.12.0",
+    "hash": "sha256-mm/OKG3zPLAeTVGZtuLxSG+jpQDOchn1oyHqBBJW2Ho="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Common",
+    "version": "4.14.0",
+    "hash": "sha256-ne/zxH3GqoGB4OemnE8oJElG5mai+/67ASaKqwmL2BE="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Common",
+    "version": "5.0.0",
+    "hash": "sha256-g4ALvBSNyHEmSb1l5TFtWW7zEkiRmhqLx4XWZu9sr2U="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Common",
+    "version": "5.12.0",
+    "hash": "sha256-D6W+G7XGmrOEyYIECYtRP+b8qP6DDJbBMYQqdhgJo98="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.CSharp",
+    "version": "4.12.0",
+    "hash": "sha256-m1i1Q5pyEq4lAoYjNE9baEjTplH8+bXx5wSA+eMmehk="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.CSharp",
+    "version": "4.14.0",
+    "hash": "sha256-5Mzj3XkYYLkwDWh17r1NEXSbXwwWYQPiOmkSMlgo1JY="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.CSharp",
+    "version": "5.0.0",
+    "hash": "sha256-ctBCkQGFpH/xT5rRE3xibu9YxPD108RuC4a4Z25koG8="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.CSharp",
+    "version": "5.12.0",
+    "hash": "sha256-H2hNtP2hcdo7RxvjQT29G7jOK/lSXPmCaqN6Ws0XGuA="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.CSharp.Workspaces",
+    "version": "4.12.0",
+    "hash": "sha256-HPvwN7k0DU3An1UJGHKxXhB7s8a3O5T9fDt+KWJ1Jow="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.NetAnalyzers",
+    "version": "11.0.100",
+    "hash": "sha256-s7Jvj3vCg1Hp9EL/ocKdJOMhI0WpjM5zJAA5ZlNqt3Y="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Workspaces.Common",
+    "version": "4.12.0",
+    "hash": "sha256-2yESL+wLDpLqz/TMRght6FDhVy0mMbfM3MyrQsJESfo="
+  },
+  {
+    "pname": "Microsoft.CodeCoverage",
+    "version": "18.12.0",
+    "hash": "sha256-hxJgGyot2CRVmTcJfuLGyRWRK3Yx5GhzeTs01nxJC0E="
+  },
+  {
+    "pname": "Microsoft.Diagnostics.NETCore.Client",
+    "version": "0.2.410101",
+    "hash": "sha256-+GC6mbob+nA9m40niHEJ/GanLYhvAx4RVjWaexcjmCA="
+  },
+  {
+    "pname": "Microsoft.Diagnostics.NETCore.Client",
+    "version": "0.2.510501",
+    "hash": "sha256-vaYSgSoyPH0XJ+CVZq+XlSyL1tJgZ5kEXKMwYx+1I9w="
+  },
+  {
+    "pname": "Microsoft.Diagnostics.Runtime",
+    "version": "3.1.512801",
+    "hash": "sha256-nDE0cI9oVGPE4aKsmq81ojRizZC/Oi+5W4N97bg3c4A="
+  },
+  {
+    "pname": "Microsoft.Diagnostics.Tracing.EventRegister",
+    "version": "1.1.28",
+    "hash": "sha256-A/gOXo0PWS8+L7OyJz1s8zDxGU39SFuvxrHZnqSLANI="
+  },
+  {
+    "pname": "Microsoft.Diagnostics.Tracing.TraceEvent",
+    "version": "3.1.21",
+    "hash": "sha256-Zk2nRqnBMWdn5FHexMOGxFiqX95sJkYdLVd3T8TMPT8="
+  },
+  {
+    "pname": "Microsoft.Diagnostics.Tracing.TraceEvent",
+    "version": "3.1.3",
+    "hash": "sha256-MVKR1ZRpUMNdRAPuXh9cp5T/hG7wu8R9wUr9bey8V60="
+  },
+  {
+    "pname": "Microsoft.DotNet.PlatformAbstractions",
+    "version": "3.1.6",
+    "hash": "sha256-RfM2qXiqdiamPkXr4IDkNc0IZSF9iTZv4uou/E7zNS0="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection",
+    "version": "11.0.0",
+    "hash": "sha256-TFlRVeUCPzcEZH2wYWZdvZNUxO3QmIP3dI7BnyRDY/U="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection",
+    "version": "6.0.0",
+    "hash": "sha256-gZuMaunMJVyvvepuzNodGPRc6eqKH//bks3957dYkPI="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
+    "version": "11.0.0",
+    "hash": "sha256-K7m6RKsAPGR7Mj4simMrLi7VTXNTRjQOHqd4fq838nA="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
+    "version": "6.0.0",
+    "hash": "sha256-SZke0jNKIqJvvukdta+MgIlGsrP2EdPkkS8lfLg7Ju4="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging",
+    "version": "11.0.0",
+    "hash": "sha256-oT1Vzv1rJXi4xcQNWdjtp7g4xukeA/n7utd1pjFFhto="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging",
+    "version": "2.1.1",
+    "hash": "sha256-HnEBmAhweBalCAeX+KZ4kEL3GXEVDBg6Uq4H4LJ56oo="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging",
+    "version": "6.0.0",
+    "hash": "sha256-8WsZKRGfXW5MsXkMmNVf6slrkw+cR005czkOP2KUqTk="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Abstractions",
+    "version": "11.0.0",
+    "hash": "sha256-i/LiRISAIagVAuNC164oL2DwTJ1XqMTi6lIZKTlB/HE="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Abstractions",
+    "version": "6.0.0",
+    "hash": "sha256-QNqcQ3x+MOK7lXbWkCzSOWa/2QyYNbdM/OEEbWN15Sw="
+  },
+  {
+    "pname": "Microsoft.Extensions.ObjectPool",
+    "version": "11.0.0",
+    "hash": "sha256-CYhWPbBsPjSyxzJaoDVGhidFp4+N9WD+vhVBwDdoro8="
+  },
+  {
+    "pname": "Microsoft.Extensions.Options",
+    "version": "11.0.0",
+    "hash": "sha256-vzIRLnhnaLpu0H9KhN7SzoHZ0xbjwPVqSU9PdeH2GKU="
+  },
+  {
+    "pname": "Microsoft.Extensions.Options",
+    "version": "6.0.0",
+    "hash": "sha256-DxnEgGiCXpkrxFkxXtOXqwaiAtoIjA8VSSWCcsW0FwE="
+  },
+  {
+    "pname": "Microsoft.Extensions.Primitives",
+    "version": "11.0.0",
+    "hash": "sha256-mlDTa1dSIt73IcNrq66s4rCvb2AHZx+uDskAilraORM="
+  },
+  {
+    "pname": "Microsoft.Extensions.Primitives",
+    "version": "6.0.0",
+    "hash": "sha256-AgvysszpQ11AiTBJFkvSy8JnwIWTj15Pfek7T7ThUc4="
+  },
+  {
+    "pname": "Microsoft.NET.Test.Sdk",
+    "version": "18.12.0",
+    "hash": "sha256-+/p7jwNpB8kPe+YqYR0RCh7sI9gcG+n+sVXpQBj2Rc0="
+  },
+  {
+    "pname": "Microsoft.NETCore.Platforms",
+    "version": "1.1.0",
+    "hash": "sha256-FeM40ktcObQJk4nMYShB61H/E8B7tIKfl9ObJ0IOcCM="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.AdapterUtilities",
+    "version": "18.0.1",
+    "hash": "sha256-LE5xsyc75ERflV/EA4A4DV+ja2LAb0KR/DPinAG+AgI="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.ObjectModel",
+    "version": "18.0.1",
+    "hash": "sha256-oJbS7SZ46RzyOQ+gCysW7qJRy7V8RlQVa5d8uajb91M="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.ObjectModel",
+    "version": "18.12.0",
+    "hash": "sha256-g59ntYgZlrIjzepT2cFoaUomPOPZw1SnxP8Lb6ovK0A="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.TestHost",
+    "version": "18.12.0",
+    "hash": "sha256-aeHpahHkSJx5ccno2u6jGdo07qNLfqaB3+OEFTP9bpg="
+  },
+  {
+    "pname": "Mono.Cecil",
+    "version": "0.11.6",
+    "hash": "sha256-0qI4MqqpSLqaAazEK1cm40xfmVlY8bMNRcDnxws6ctU="
+  },
+  {
+    "pname": "NETStandard.Library",
+    "version": "2.0.3",
+    "hash": "sha256-Prh2RPebz/s8AzHb2sPHg3Jl8s31inv9k+Qxd293ybo="
+  },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "13.0.4",
+    "hash": "sha256-8JCB1FdAW681qXP6DFDWvycu1oPyVoxaYgpJ2pUvZSk="
+  },
+  {
+    "pname": "Nito.Collections.Deque",
+    "version": "1.2.1",
+    "hash": "sha256-ChbJEzfLZyNpx6UlQTPEIvRUYt3VOL7BFzFXxlVXNY8="
+  },
+  {
+    "pname": "Perfolizer",
+    "version": "0.6.1",
+    "hash": "sha256-qOJC6qGUPkaFbFSUCTWBTaA/lZggT1azHhMV9bwfXyg="
+  },
+  {
+    "pname": "Pragmastat",
+    "version": "3.2.4",
+    "hash": "sha256-6UbeIVhEkZFE0BWndaHHAehmgR1026Ik6nPlrH5Ys5k="
+  },
+  {
+    "pname": "Sarif.Sdk",
+    "version": "5.9.0",
+    "hash": "sha256-GtAznzIE+oxafK8+YNNVCmHTIVEwQ8U4CTBWoiR/69U="
+  },
+  {
+    "pname": "SHA3.Net",
+    "version": "2.0.0",
+    "hash": "sha256-rNwk9ry52bN95FeNqNC29FokNRRzKw3XnojO/UzHlYc="
+  },
+  {
+    "pname": "StyleCop.Analyzers",
+    "version": "1.3.180",
+    "hash": "sha256-+CG2/3XUHoJks4ebwQizep4g0cladbai3Muw1tf4jOo="
+  },
+  {
+    "pname": "Sugiyama",
+    "version": "0.17.0",
+    "hash": "sha256-Kn1tl1ObciPpZXiIsSI125ODhQDhZyL8FMe/RSY1TYg="
+  },
+  {
+    "pname": "System.Buffers",
+    "version": "4.5.1",
+    "hash": "sha256-wws90sfi9M7kuCPWkv1CEYMJtCqx9QB/kj0ymlsNaxI="
+  },
+  {
+    "pname": "System.CodeDom",
+    "version": "9.0.5",
+    "hash": "sha256-XIZLBpvIDxx6h6tfvG5wz2BJ6O4f1IwCXn1mC4RLXlY="
+  },
+  {
+    "pname": "System.Collections.Immutable",
+    "version": "8.0.0",
+    "hash": "sha256-F7OVjKNwpqbUh8lTidbqJWYi476nsq9n+6k0+QVRo3w="
+  },
+  {
+    "pname": "System.Composition",
+    "version": "8.0.0",
+    "hash": "sha256-rA118MFj6soKN++BvD3y9gXAJf0lZJAtGARuznG5+Xg="
+  },
+  {
+    "pname": "System.Composition.AttributedModel",
+    "version": "8.0.0",
+    "hash": "sha256-n3aXiBAFIlQicSRLiNtLh++URSUxRBLggsjJ8OMNRpo="
+  },
+  {
+    "pname": "System.Composition.Convention",
+    "version": "8.0.0",
+    "hash": "sha256-Z9HOAnH1lt1qc38P3Y0qCf5gwBwiLXQD994okcy53IE="
+  },
+  {
+    "pname": "System.Composition.Hosting",
+    "version": "8.0.0",
+    "hash": "sha256-axKJC71oKiNWKy66TVF/c3yoC81k03XHAWab3mGNbr0="
+  },
+  {
+    "pname": "System.Composition.Runtime",
+    "version": "8.0.0",
+    "hash": "sha256-AxwZ29+GY0E35Pa255q8AcMnJU52Txr5pBy86t6V1Go="
+  },
+  {
+    "pname": "System.Composition.TypedParts",
+    "version": "8.0.0",
+    "hash": "sha256-+ZJawThmiYEUNJ+cB9uJK+u/sCAVZarGd5ShZoSifGo="
+  },
+  {
+    "pname": "System.Diagnostics.DiagnosticSource",
+    "version": "11.0.0",
+    "hash": "sha256-FuaU6DqW2p4n4VA4sQwKN6h2BUMyh8tGT8TR+eRZdkc="
+  },
+  {
+    "pname": "System.Interactive.Async",
+    "version": "7.0.1",
+    "hash": "sha256-XCw2cZ8FLZroVZkQL0WC6k6H4XMsIvZAxV79KLV7jC0="
+  },
+  {
+    "pname": "System.IO.Hashing",
+    "version": "11.0.0",
+    "hash": "sha256-Af3vFimAmfT/MwFhFW616SRvjUdq/ZuwOUv8NKk3+qg="
+  },
+  {
+    "pname": "System.IO.Pipelines",
+    "version": "8.0.0",
+    "hash": "sha256-LdpB1s4vQzsOODaxiKstLks57X9DTD5D6cPx8DE1wwE="
+  },
+  {
+    "pname": "System.Linq.Async",
+    "version": "7.0.1",
+    "hash": "sha256-dhEZUF9fTC35fga2Myfuoiwvvtk8FJAY0yCXhJ68mrw="
+  },
+  {
+    "pname": "System.Management",
+    "version": "9.0.5",
+    "hash": "sha256-r1BSfaOI0SSl3ScAUXIYDiEjnljqEJ5Ncx3fXjtwTaU="
+  },
+  {
+    "pname": "System.Memory",
+    "version": "4.5.5",
+    "hash": "sha256-EPQ9o1Kin7KzGI5O3U3PUQAZTItSbk9h/i4rViN3WiI="
+  },
+  {
+    "pname": "System.Numerics.Vectors",
+    "version": "4.4.0",
+    "hash": "sha256-auXQK2flL/JpnB/rEcAcUm4vYMCYMEMiWOCAlIaqu2U="
+  },
+  {
+    "pname": "System.Numerics.Vectors",
+    "version": "4.5.0",
+    "hash": "sha256-qdSTIFgf2htPS+YhLGjAGiLN8igCYJnCCo6r78+Q+c8="
+  },
+  {
+    "pname": "System.Reflection.Metadata",
+    "version": "8.0.0",
+    "hash": "sha256-dQGC30JauIDWNWXMrSNOJncVa1umR1sijazYwUDdSIE="
+  },
+  {
+    "pname": "System.Reflection.TypeExtensions",
+    "version": "4.7.0",
+    "hash": "sha256-GEtCGXwtOnkYejSV+Tfl+DqyGq5jTUaVyL9eMupMHBM="
+  },
+  {
+    "pname": "System.Runtime.CompilerServices.Unsafe",
+    "version": "4.5.3",
+    "hash": "sha256-lnZMUqRO4RYRUeSO8HSJ9yBHqFHLVbmenwHWkIU20ak="
+  },
+  {
+    "pname": "System.Runtime.CompilerServices.Unsafe",
+    "version": "6.0.0",
+    "hash": "sha256-bEG1PnDp7uKYz/OgLOWs3RWwQSVYm+AnPwVmAmcgp2I="
+  },
+  {
+    "pname": "System.Text.Encoding.CodePages",
+    "version": "7.0.0",
+    "hash": "sha256-eCKTVwumD051ZEcoJcDVRGnIGAsEvKpfH3ydKluHxmo="
+  },
+  {
+    "pname": "System.Threading.Channels",
+    "version": "7.0.0",
+    "hash": "sha256-Cu0gjQsLIR8Yvh0B4cOPJSYVq10a+3F9pVz/C43CNeM="
+  },
+  {
+    "pname": "System.Threading.Tasks.Extensions",
+    "version": "4.5.4",
+    "hash": "sha256-owSpY8wHlsUXn5xrfYAiu847L6fAKethlvYx97Ri1ng="
+  },
+  {
+    "pname": "XoshiroPRNG.Net",
+    "version": "1.6.0",
+    "hash": "sha256-ieH4rSZSrtQRCflJ/YiWiVnPcytIcgorH0TXsVr7Hyc="
+  },
+  {
+    "pname": "xunit",
+    "version": "2.9.3",
+    "hash": "sha256-BPrpSbjlIB7PoH+ocCusqMDrMZgRQZSzeTeJzHK/I9c="
+  },
+  {
+    "pname": "xunit.abstractions",
+    "version": "2.0.3",
+    "hash": "sha256-0D1y/C34iARI96gb3bAOG8tcGPMjx+fMabTPpydGlAM="
+  },
+  {
+    "pname": "xunit.analyzers",
+    "version": "1.18.0",
+    "hash": "sha256-DOgamLnfi9Ua5IDm3JVm9MaOFbSSbmq5l8j2NPO3qd0="
+  },
+  {
+    "pname": "xunit.assert",
+    "version": "2.9.3",
+    "hash": "sha256-vHYOde8bd10pOmr7iTAYNtPlqHzsJl4x3t1DDuYdDCA="
+  },
+  {
+    "pname": "xunit.core",
+    "version": "2.9.3",
+    "hash": "sha256-qkVQ8Jw/LZWmxirkPOwiry7bvZn3IuaRzu/sp2H8anw="
+  },
+  {
+    "pname": "xunit.extensibility.core",
+    "version": "2.9.3",
+    "hash": "sha256-mcpVX+m0R7F0ev9CaBnbai9gtu4GVcqijEuRqe89D0g="
+  },
+  {
+    "pname": "xunit.extensibility.execution",
+    "version": "2.9.3",
+    "hash": "sha256-2rxMs2Dt4cAcmOFMwP5Yd3RpP0BnmiL8cXlKysXY0jw="
+  },
+  {
+    "pname": "xunit.runner.visualstudio",
+    "version": "4.0.1",
+    "hash": "sha256-c9jZppuLQF9rD6JGr+38OvuHBhWJ+XKyUPpDQP9Gn/U="
+  },
+  {
+    "pname": "YamlDotNet",
+    "version": "18.1.0",
+    "hash": "sha256-Wf/mWt5nrZ2IYmf4d7Y0pFA2PLgblOGducpMNkYUFvY="
+  },
+  {
+    "pname": "ZeroAllocJobScheduler",
+    "version": "1.1.2",
+    "hash": "sha256-L7bRjKPg5IX4uim/sfSuZGtx0WHBTzkvffxGN12IhJo="
+  }
+]
diff --git a/pkgs/by-name/th/thrive/package.nix b/pkgs/by-name/th/thrive/package.nix
new file mode 100644
index 000000000000..9380e2c5178c
--- /dev/null
+++ b/pkgs/by-name/th/thrive/package.nix
@@ -0,0 +1,373 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  godot_4_7-mono,
+  dotnet-sdk_10,
+  dotnet-runtime_10,
+  dotnetCorePackages,
+  writableTmpDirAsHomeHook,
+  autoPatchelfHook,
+  makeWrapper,
+  ouch,
+  cmake,
+  python3Minimal,
+  alsa-lib,
+  libGL,
+  libpulseaudio,
+  libx11,
+  libxcursor,
+  libxext,
+  libxfixes,
+  libxi,
+  libxinerama,
+  libxkbcommon,
+  libxrandr,
+  libxrender,
+  libdecor,
+  wayland,
+  udev,
+  vulkan-loader,
+  nix-update-script,
+}:
+
+let
+  godot = godot_4_7-mono.overrideAttrs {
+    dotnet-sdk = dotnet-sdk_10;
+  };
+
+  dotnetRoot = "${dotnet-runtime_10}/share/dotnet";
+
+  godotLinuxArchitecture =
+    if stdenv.hostPlatform.isx86_64 then
+      "x86_64"
+    else if stdenv.hostPlatform.isAarch64 then
+      "arm64"
+    else
+      throw "thrive: unsupported Linux architecture (${stdenv.hostPlatform.system})";
+
+  godotLinuxExportSuffix = lib.optionalString stdenv.hostPlatform.isLinux godotLinuxArchitecture;
+
+  # AVX only exists on x86-64 Linux here. macOS and ARM can only use the non-AVX libraries.
+  buildsAvx = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64;
+
+  # The exported executable has no RUNPATH for libraries loaded by Godot's
+  # display drivers through dlopen (X11, Wayland, and EGL).
+  linuxRuntimeLibs = [
+    alsa-lib
+    libGL
+    libpulseaudio
+    libx11
+    libxcursor
+    libxext
+    libxfixes
+    libxi
+    libxinerama
+    libxkbcommon
+    libxrandr
+    libxrender
+    libdecor
+    wayland
+    udev
+    vulkan-loader
+  ];
+in
+stdenv.mkDerivation (
+  dotnetCorePackages.addNuGetDeps
+    {
+      nugetDeps = ./deps.json;
+      overrideFetchAttrs = old: {
+        nativeBuildInputs = lib.remove godot old.nativeBuildInputs;
+        dontBuild = false;
+        buildPhase = ''
+          dotnet restore
+        '';
+      };
+    }
+    (finalAttrs: {
+      pname = "thrive";
+      version = "1.9.0";
+
+      __structuredAttrs = true;
+      strictDeps = true;
+
+      src = fetchFromGitHub {
+        owner = "Revolutionary-Games";
+        repo = "Thrive";
+        tag = "v${finalAttrs.version}";
+        fetchSubmodules = true;
+        fetchLFS = true;
+        hash = "sha256-48Lo84hx8/gtpovUqNzfE/WJPMbBAu7MEa1n7HE7URo=";
+      };
+
+      nativeBuildInputs = [
+        godot
+        dotnet-sdk_10
+        makeWrapper
+        ouch
+        cmake
+        python3Minimal
+        writableTmpDirAsHomeHook
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+      buildInputs = lib.optionals stdenv.hostPlatform.isLinux (map lib.getLib linuxRuntimeLibs);
+
+      dontUseCmakeConfigure = true;
+
+      patches = [
+        # Fixes compiling the native libraries with GCC
+        (fetchpatch {
+          url = "https://github.com/Revolutionary-Games/Thrive/commit/301e16bd6b7509c8861e72c9d9dddb6edcdf07b5.patch";
+          hash = "sha256-PBkU75RxWMOL+gNITTUq0/KUgH7h636Ljw6Sesh3SlI=";
+        })
+        # Fixes compiling the native libraries for ARM Linux and Apple clang
+        (fetchpatch {
+          url = "https://github.com/Revolutionary-Games/Thrive/commit/f48e9c514d7d9067226032c27039c99d2bce257f.patch";
+          hash = "sha256-fZ448w1e3rHcqG7GgxOcEtmE5XnCRKCbghHQIFc8fBs=";
+        })
+      ];
+
+      postPatch =
+        let
+          revisionJSON = builtins.toJSON {
+            Commit = finalAttrs.src.tag;
+            Branch = "master";
+            # Stand-in time
+            BuiltAt = "2000-01-01T00:00:00Z";
+            DevBuild = false;
+          };
+        in
+        ''
+          printf '<?xml version="1.0" encoding="utf-8"?>\n<configuration>\n</configuration>\n' > NuGet.Config
+
+          # Simulate Git
+          mkdir --parents simulation_parameters
+          printf '%s\n' '${revisionJSON}' > simulation_parameters/revision.json
+
+          # Remove hardcoded LLD (more durable to let nix link)
+          substituteInPlace CMakeLists.txt --replace-fail '-fuse-ld=lld' ""
+
+          # Replicate Scripts/PackageTool.cs export-only project settings and keep
+          # ThriveScriptsShared intermediate C# build outputs out of Thrive.pck.
+          substituteInPlace project.godot \
+            --replace-fail '[rendering]' $'[rendering]\n\nenvironment/defaults/default_clear_color=Color(0, 0, 0, 1)'
+          substituteInPlace export_presets.cfg \
+            --replace-fail 'Scripts/*,' 'Scripts/*, ThriveScriptsShared/bin/*, ThriveScriptsShared/obj/*,'
+        ''
+        + lib.optionalString (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) ''
+          # Remove the hardcodes (I guess it hasn't been tested for arm?)
+          substituteInPlace export_presets.cfg \
+            --replace-fail 'export_path="builds/Thrive.x86_64"' 'export_path="builds/Thrive.arm64"' \
+            --replace-fail 'binary_format/architecture="x86_64"' 'binary_format/architecture="arm64"'
+
+          # ARM hardware uses ETC2/ASTC texture compression, which the preset
+          # disables by default; without it the exported pck has no compressed
+          # textures and loading them fails at runtime.
+          substituteInPlace export_presets.cfg \
+            --replace-fail 'texture_format/etc2_astc=false' 'texture_format/etc2_astc=true'
+
+          # Upstream leaves the arm64 GDExtension entries disabled with an .arm64 suffix.
+          substituteInPlace lib/thrive_extension.gdextension \
+            --replace-fail '# linux.debug.arm64 = "res://lib/debug/libthrive_extension_without_avx.arm64.so"' \
+              'linux.debug.arm64 = "res://lib/debug/libthrive_extension_without_avx.so"' \
+            --replace-fail '# linux.release.arm64 = "res://lib/libthrive_extension_without_avx.arm64.so"' \
+              'linux.release.arm64 = "res://lib/libthrive_extension_without_avx.so"'
+
+          # The CPU feature check is x86-only; use the compatibility library on
+          # ARM like on macOS so the game doesn't refuse to start.
+          substituteInPlace src/native/interop/NativeInterop.cs \
+            --replace-fail 'if (OperatingSystem.IsMacOS())' \
+              'if (OperatingSystem.IsMacOS() || RuntimeInformation.ProcessArchitecture == Architecture.Arm64)' \
+            --replace-fail 'GD.Print("Mac detected so skipping CPU check and not trying to use AVX");' \
+              'GD.Print("Non-x86 CPU detected so skipping CPU check and not trying to use AVX");'
+        ''
+        + ''
+          # Nix only builds release native libraries (--debug false), so point all
+          # debug GDExtension entries at res://lib/ for Godot's editor pass during export.
+          substituteInPlace lib/thrive_extension.gdextension \
+            --replace-quiet '"res://lib/debug/' '"res://lib/'
+        ''
+        + lib.optionalString stdenv.hostPlatform.isDarwin ''
+          substituteInPlace third_party/JoltPhysics/Jolt/Compute/MTL/ComputeSystemMTL.mm --replace-fail MTLPipelineOptionBindingInfo MTLPipelineOptionArgumentInfo
+        '';
+
+      # Build native C++ libraries
+      preBuild = ''
+        # Doesn't seem to respect even NativeBuildInputs unless we do this
+        mkdir --parents "$NIX_BUILD_TOP/bin"
+        ln --symbolic "${lib.getExe godot}" "$NIX_BUILD_TOP/bin/godot"
+        export PATH="$NIX_BUILD_TOP/bin:$PATH"
+
+        export DOTNET_ROOT="${dotnetRoot}"
+        # Both variants are needed, since the game falls back to the non-AVX library on CPUs without AVX
+        prepareApiFile="--prepare-api-file"
+        for variant in ${lib.optionalString buildsAvx "avx "}no-avx; do
+          extraFlag=""
+          [ "$variant" = "no-avx" ] && extraFlag="--disable-avx"
+          dotnet run --project Scripts -- native Build Install \
+            $prepareApiFile \
+            $extraFlag \
+            --debug false \
+            --compiler "$CXX" \
+            --c-compiler "$CC"
+          prepareApiFile=""
+        done
+      '';
+
+      buildPhase =
+        let
+          inherit (stdenv.hostPlatform) isLinux isDarwin;
+          exportTemplates = godot.export-templates-bin + "/share/godot/export_templates";
+
+          godotDataDir =
+            if isLinux then "$HOME/.local/share/godot" else "$HOME/Library/Application Support/Godot";
+
+          exportPreset = if isLinux then "Linux/X11" else "Mac OSX";
+          exportOutput = if isLinux then "Thrive.${godotLinuxExportSuffix}" else "Thrive.zip";
+
+          dotnetRid = dotnetCorePackages.systemToDotnetRid stdenv.hostPlatform.system;
+        in
+        ''
+          shopt -s globstar
+          runHook preBuild
+
+          mkdir --parents "${godotDataDir}"
+          rm --recursive --force "${godotDataDir}/export_templates"
+          ln --symbolic --force --no-dereference "${exportTemplates}" "${godotDataDir}/export_templates"
+
+          # Compile the Debug C# assembly before exporting: Godot's editor pass loads it
+          # to validate C# autoloads, custom [Signal] delegates, and bound-argument signal
+          # connections while packing scenes into Thrive.pck.
+          dotnet build Thrive.csproj
+
+          # Publish the ExportRelease build (excluding test/gdUnit4 assemblies) without
+          # --self-contained so the game links dynamically against dotnet-runtime_10.
+          dotnet publish Thrive.csproj \
+            --configuration ExportRelease \
+            --runtime ${dotnetRid} \
+            --no-self-contained \
+            --output builds/publish
+
+          mkdir --parents builds
+          godot --headless --export-release "${exportPreset}" "builds/${exportOutput}" ${lib.optionalString isDarwin "&& ouch --yes decompress builds/Thrive.zip --dir builds"}
+
+          # .NET's DllImport resolves against filesystem paths, not the PCK.
+          # Collect all platform native libraries from the build tree and create
+          # unadorned symlinks so DllImport("thrive_native") etc. work.
+          mkdir --parents builds/native
+
+          ext="${stdenv.hostPlatform.extensions.sharedLibrary}"
+          for filepath in native_libs/**/*"''${ext}"; do
+            # Protect against empty matches
+            [ -e "$filepath" ] || continue
+
+            cp -v --remove-destination "$filepath" builds/native/
+
+            # Unadorned names are for the AVX library when it exists, so only fall back to the non-AVX library
+            # when there isn't one
+            base="''${filepath##*/}"
+            if [[ "$base" == *"_without_avx''${ext}" ]]; then
+              unadorned="''${base%"_without_avx''${ext}"}''${ext}"
+              [ -e "builds/native/$unadorned" ] || ln --symbolic "$base" "builds/native/$unadorned"
+            fi
+          done
+
+          runHook postBuild
+        '';
+
+      installPhase = ''
+        runHook preInstall
+      ''
+      + lib.optionalString stdenv.hostPlatform.isDarwin ''
+        bundleRoot="$out/Applications/Thrive.app"
+        macAppRoot="$bundleRoot/Contents"
+        macDir="$macAppRoot/MacOS"
+        thriveBin="$macDir/Thrive"
+        thriveReal="$macDir/thrive-real"
+        dataDir="$macAppRoot/Resources/data_Thrive_macos_arm64"
+
+        install --directory "$out/Applications" "$out/bin"
+        cp --recursive builds/Thrive.app "$out/Applications/Thrive.app"
+
+        mkdir --parents "$dataDir"
+        cp --archive builds/publish/* "$dataDir/"
+        cp --archive --dereference "${godot}/libexec/GodotSharp/Api/Release/"* "$dataDir/"
+
+        # hostfxr is dlopen'd from the assembly data dir, not via DOTNET_ROOT
+        cp --archive --dereference "${dotnetRoot}"/host/fxr/*/libhostfxr${stdenv.hostPlatform.extensions.sharedLibrary} "$dataDir/"
+
+        # hostfxr resolves shared/Microsoft.NETCore.App/ relative to .app bundle root
+        mkdir --parents "$bundleRoot/shared/Microsoft.NETCore.App"
+        ln --symbolic --force "${dotnetRoot}/shared/Microsoft.NETCore.App/"*/ "$bundleRoot/shared/Microsoft.NETCore.App/"
+
+        # runtimeconfig may reference 10.0.0; alias the actual version
+        ln --symbolic --force "$(basename "${dotnetRoot}"/shared/Microsoft.NETCore.App/*/)" \
+          "$bundleRoot/shared/Microsoft.NETCore.App/10.0.0"
+
+        for file in builds/native/*; do
+          install -D --mode 644 "$file" "$macDir/$(basename "$file")"
+          cp --archive --dereference "$file" "$dataDir/"
+        done
+
+        # Godot loads the .pck from beside the real binary, not the wrapper.
+        mv "$thriveBin" "$thriveReal"
+        ln --symbolic --force ../Resources/Thrive.pck "$thriveReal.pck"
+
+        # Wrap both with proper DOTNET_ROOT
+        for thriveWrapper in "$thriveBin" "$out/bin/thrive"; do
+          makeWrapper "$thriveReal" "$thriveWrapper" --set DOTNET_ROOT "${dotnetRoot}"
+        done
+      ''
+      + lib.optionalString stdenv.hostPlatform.isLinux ''
+        exe="builds/Thrive.${godotLinuxExportSuffix}"
+        dataDir="$out/libexec/data_Thrive_linuxbsd_${godotLinuxArchitecture}"
+
+        install -D --mode 755 --target-directory "$out/libexec" "$exe"
+        # Godot names the resource pack after the project, not the architecture-suffixed executable.
+        install -D --mode 644 --target-directory "$out/libexec" builds/Thrive.pck
+        mkdir --parents "$dataDir"
+        cp --archive builds/publish/* "$dataDir/"
+        cp --archive --dereference "${godot}/libexec/GodotSharp/Api/Release/"* "$dataDir/"
+        hostfxrPath="$(realpath "${dotnetRoot}"/host/fxr/*/libhostfxr${stdenv.hostPlatform.extensions.sharedLibrary})"
+        # Keep the flat path Godot probes, but load the same canonical runtime
+        # library first so hostfxr can infer dotnet_root from its real location.
+        ln --symbolic "$hostfxrPath" "$dataDir/libhostfxr${stdenv.hostPlatform.extensions.sharedLibrary}"
+        for file in builds/native/*; do
+          install -D --mode 644 "$file" "$out/libexec/lib/$(basename "$file")"
+          cp --archive --dereference "$file" "$dataDir/"
+        done
+        install -D --mode 644 assets/misc/icon.png "$out/share/icons/hicolor/256x256/apps/thrive.png"
+
+        mkdir --parents "$out/bin"
+        makeWrapper "$out/libexec/Thrive.${godotLinuxExportSuffix}" "$out/bin/thrive" \
+          --set DOTNET_ROOT "${dotnetRoot}" \
+          --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath linuxRuntimeLibs}" \
+          --prefix LD_PRELOAD : "$hostfxrPath" \
+          --run "cd $out/libexec"
+      ''
+      + ''
+        runHook postInstall
+      '';
+
+      passthru = {
+        updateScript = nix-update-script { };
+      };
+
+      meta = {
+        description = "Evolution simulation game about surviving as a microbe on an alien world";
+        longDescription = ''
+          Thrive is an open-source evolution simulation. The player starts as a microbe on an alien world and
+          adapts to survive in a sandbox science setting. Gameplay includes cell stage mechanics, strategy
+          elements, and scientific inspiration from biology. The source project uses the Godot engine with C#.
+        '';
+        homepage = "https://revolutionarygamesstudio.com/";
+        changelog = "https://github.com/Revolutionary-Games/Thrive/releases/tag/v${finalAttrs.version}";
+        license = lib.licenses.gpl3Plus;
+        maintainers = with lib.maintainers; [ philocalyst ];
+        mainProgram = "thrive";
+        platforms = with lib.platforms; darwin ++ linux;
+      };
+    })
+)
