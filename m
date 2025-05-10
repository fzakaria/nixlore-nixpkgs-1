From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] percona-server_8_0: fix compiling on darwin
Date: Sat, 10 May 2025 10:39:25 +0000
Message-ID: <401322.rc2083104833@nixpkgs.nixlore.dev>
In-Reply-To: <401322.rc2063192667@nixpkgs.nixlore.dev>
References: <401322@nixpkgs.nixlore.dev> <401322.rc2063192667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401322#discussion_r2083104833
X-GitHub-Login: osnyx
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

I do not think we have to split up the patch into the smallest possible parts just by principle, this can also affect readability. So I think your approach is feasible.
Another reason for splitting the patch into the base patch you adapted, and the changes you made yourself on top, could be making it easier to pull in future changes from mysql as well. But instead you can just optionally reference the base patch by URI in the comment on top of the patch that currently only holds the license.

One minor license nitpick is that, when distributing modified cersions of GPL source code, [you need to clearly state that you've modified the source](https://www.gnu.org/licenses/old-licenses/gpl-2.0.html.en#SEC3) (2.a), adding your own copyright notice there.
