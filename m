From: "joshheinrichs-shopify" <joshheinrichs-shopify@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] percona-server_8_0: fix compiling on darwin
Date: Fri, 09 May 2025 12:52:54 +0000
Message-ID: <401322.rc2081607712@nixpkgs.nixlore.dev>
In-Reply-To: <401322.rc2063192667@nixpkgs.nixlore.dev>
References: <401322@nixpkgs.nixlore.dev> <401322.rc2063192667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401322#discussion_r2081607712
X-GitHub-Login: joshheinrichs-shopify
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/percona-server/libcpp-fixes.patch b/pkgs/servers/sql/percona-server/libcpp-fixes.patch
> @@ -0,0 +1,207 @@
> [...]
> ++   This program is distributed in the hope that it will be useful,
> ++   but WITHOUT ANY WARRANTY; without even the implied warranty of
> ++   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> ++   GNU General Public License, version 2.0, for more details.
> ++
> ++   You should have received a copy of the GNU General Public License
> ++   along with this program; if not, write to the Free Software
> ++   Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301  USA */

sorry it took me a while to get back to this!

this patch is adapted from a patch to mysql80 in nixpkgs[1] which a change in mysql 9.2 backported to 8.0[2][3], hence the license. there's an extra bit in there to apply the changes to `range_optimizer/index_range_scan_plan.cc`. i could split this up so i instead reference the patch out of mysql80 and then only add the `range_optimizer/index_range_scan_plan.cc` bit as a separate patch to percona. i just couldn't find any other examples of packages using patches from other packages and it felt better to keep things together since it's one logical change. no strong preference on my end though.

[1] https://github.com/NixOS/nixpkgs/blob/33949e56e5d67374ca143da77bcc8ab994c4a2e6/pkgs/servers/sql/mysql/libcpp-fixes.patch
[2] https://github.com/NixOS/nixpkgs/pull/374591#issuecomment-2615855076
[3] https://github.com/mysql/mysql-server/commit/3a51d7fca76e02257f5c42b6a4fc0c5426bf0421
